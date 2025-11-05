//-------------------------------------------------------------------------
//    Ball.sv                                                            --
//    Viral Mehta                                                        --
//    Spring 2005                                                        --
//                                                                       --
//    Modified by Stephen Kempf     03-01-2006                           --
//                                  03-12-2007                           --
//    Translated by Joe Meng        07-07-2013                           --
//    Modified by Zuofu Cheng       08-19-2023                           --
//    Modified by Satvik Yellanki   12-17-2023                           --
//    Fall 2024 Distribution                                             --
//                                                                       --
//    For use with ECE 385 USB + HDMI Lab                                --
//    UIUC ECE Department                                                --
//-------------------------------------------------------------------------


module  ball 
( 
    input  logic        Reset, 
    input  logic        frame_clk, // vga clk
    input  logic [7:0]  keycode0, keycode1,

    output logic [9:0]  BallX, 
    output logic [9:0]  BallY, 
    output logic [9:0]  BallS 
);
    

	 
    parameter [9:0] Ball_X_Center=320;  // Center position on the X axis
    parameter [9:0] Ball_Y_Center=240;  // Center position on the Y axis
    parameter [9:0] Ball_X_Min=0;       // Leftmost point on the X axis
    parameter [9:0] Ball_X_Max=639;     // Rightmost point on the X axis
    parameter [9:0] Ball_Y_Min=0;       // Topmost point on the Y axisc:\Users\pleog\OneDrive\¤å¥ó\uiuc\junior 1sem\ece385\final project\final project ball.sv
    parameter [9:0] Ball_Y_Max=479;     // Bottommost point on the Y axis
    parameter [9:0] Ball_X_Step=5;      // Step size on the X axis
    parameter [9:0] Ball_Y_Step=5;      // Step size on the Y axis

    parameter [9:0] wg_x_start = 450;
    parameter [9:0] wg_y_start = 432; //ball is centered at 383, radius = 16



    logic [9:0] Ball_X_Motion; //current x position
    logic [9:0] Ball_X_Motion_next; //the next x movement
    logic [9:0] Ball_Y_Motion; //current y position
    logic [9:0] Ball_Y_Motion_next; // next y movement
   
    logic [9:0] Ball_X_edge_next; //the next x movemen
    logic [9:0] Ball_Y_edge_next; // next y movement

    logic [9:0] Ball_X_next; //next x position
    logic [9:0] Ball_Y_next; ///next y position

    assign BallS = 16;
    
    //collision
    logic ball_up, ball_down, ball_left, ball_right;
    //the edge of the ball
    logic signed [4:0] edge_offset_x;
    logic signed [4:0] edge_offset_y;
    logic neg_frame_clk;
    assign neg_frame_clk = ~frame_clk;
    //the color of the next pixel
    logic [3:0] red_next, green_next, blue_next;
    //where address of the pixel
    logic [18:0] rom_address;

    //ground 
    parameter [9:0] wall_x_start1 = 0;
    parameter [9:0] wall_x_end1 = 639;
    parameter [9:0] wall_y_start1 = 463;
    parameter [9:0] wall_y_end1 = 479;
    //wall2
    parameter [9:0] wall_x_start2 = 16;
    parameter [9:0] wall_x_end2 = 319;
    parameter [9:0] wall_y_start2 = 335;
    parameter [9:0] wall_y_end2 = 415;
    //wall3
    parameter [9:0] wall_x_start3 = 320;
    parameter [9:0] wall_x_end3 = 559;
    parameter [9:0] wall_y_start3 = 367;
    parameter [9:0] wall_y_end3 = 383;
    //wall4 left
    parameter [9:0] wall_x_start4 = 0;
    parameter [9:0] wall_x_end4 = 15;
    parameter [9:0] wall_y_start4 = 21;
    parameter [9:0] wall_y_end4 = 464;
    //wall5 right
    parameter [9:0] wall_x_start5 = 623;
    parameter [9:0] wall_x_end5 = 639;
    parameter [9:0] wall_y_start5 = 21;
    parameter [9:0] wall_y_end5 = 464;
    //wall6 top
    parameter [9:0] wall_x_start6 = 0;
    parameter [9:0] wall_x_end6 = 639;
    parameter [9:0] wall_y_start6 = 0;
    parameter [9:0] wall_y_end6 = 20;
    //wall7 
    parameter [9:0] wall_x_start7 = 575;
    parameter [9:0] wall_x_end7 = 622;
    parameter [9:0] wall_y_start7 = 415;
    parameter [9:0] wall_y_end7 = 462;
    //wall8
    parameter [9:0] wall_x_start8 = 85;
    parameter [9:0] wall_x_end8 = 622;
    parameter [9:0] wall_y_start8 = 250;
    parameter [9:0] wall_y_end8 = 287;
    //wall9
    parameter [9:0] wall_x_start9 = 16;
    parameter [9:0] wall_x_end9 = 559;
    parameter [9:0] wall_y_start9 = 186;
    parameter [9:0] wall_y_end9 = 213;
    //wall10
    parameter [9:0] wall_x_start10 = 16;
    parameter [9:0] wall_x_end10 = 95;
    parameter [9:0] wall_y_start10 = 120;
    parameter [9:0] wall_y_end10 = 190;
    //wall11
    parameter [9:0] wall_x_start11 = 160;
    parameter [9:0] wall_x_end11 = 622;
    parameter [9:0] wall_y_start11 = 100;
    parameter [9:0] wall_y_end11 = 116;
    //wall12
    parameter [9:0] wall_x_start12 = 450;
    parameter [9:0] wall_x_end12 = 622;
    parameter [9:0] wall_y_start12 = 288;
    parameter [9:0] wall_y_end12 = 340;



    always_comb begin
         Ball_Y_Motion_next = Ball_Y_Motion; // set default motion to be same as prev clock cycle 
         Ball_X_Motion_next = Ball_X_Motion;


        //modify to control ball motion with the keycode
        //w
        if ((keycode0 == 8'h1A )) //W
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
            Ball_X_Motion_next = 0;
            edge_offset_y = -16;
            edge_offset_x = 0;
        end
        else if (keycode0 == 8'h16) //S
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
            Ball_X_Motion_next = 0;
        end
        else if ((keycode0 == 8'h04)) //A
        begin
            Ball_Y_Motion_next = 0;
            Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
            edge_offset_x = -16;
            edge_offset_y = 0;

        end
        else if ((keycode0 == 8'h07)) //D
        begin
            Ball_Y_Motion_next = 0;
            Ball_X_Motion_next = Ball_X_Step;
            edge_offset_x = 16;
            edge_offset_y = 0;
        end 
        else begin
            Ball_Y_Motion_next = 0;
            Ball_X_Motion_next = 0;
            edge_offset_x = 0;
            edge_offset_y = 0;

        end

        //hardcode
        //wall1 (ground) ball top
        if(((BallX - BallS) >= wall_x_start1) && ((BallX + BallS) <= wall_x_end1)
            && ((BallY + BallS) >= wall_y_start1)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end   

        //wall4 left
        if(((BallY - BallS) >= wall_y_start4) && ((BallY + BallS) <= wall_y_end4)
            && ((BallX - BallS) <= wall_x_end4)) 
        begin
            Ball_X_Motion_next = Ball_X_Step;
        end   

        //wall5 right
        if(((BallY - BallS) >= wall_y_start5) && ((BallY + BallS) <= wall_y_end5)
            && ((BallX + BallS) >= wall_x_start5)) 
        begin
            Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
        end   

        //wall6 top
        if(((BallX - BallS) >= wall_x_start6) && ((BallX + BallS) <= wall_x_end6)
            && ((BallY - BallS) <= wall_y_end6)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end   

        //wall2 ball below
        if(((BallX - BallS) >= wall_x_start2) && ((BallX + BallS) <= wall_x_end2)
            && ((BallY - BallS) <= wall_y_end2) && ((BallY - BallS) >= wall_y_start2)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end  
        //wall2 ball above
        if(((BallX - BallS) >= wall_x_start2) && ((BallX + BallS) <= wall_x_end2)
            && ((BallY + BallS) >= wall_y_start2) && ((BallY + BallS) <= wall_y_end2)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end 
        //wall2 ball right
        if(((BallY) >= wall_y_start2) && ((BallY) <= wall_y_end2)
            && ((BallX - BallS) <= wall_x_end2) && ((BallX - BallS) >= wall_x_start2)) 
        begin 
            Ball_X_Motion_next = Ball_X_Step;
        end 

        //wall3 ball below
        if(((BallX - BallS) >= wall_x_start3) && ((BallX + BallS) <= wall_x_end3)
            && ((BallY - BallS) <= wall_y_end3) && ((BallY - BallS) >= wall_y_start3)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end 
        //wall3 ball above
        if(((BallX - BallS) >= wall_x_start3) && ((BallX + BallS) <= wall_x_end3)
            && ((BallY + BallS) >= wall_y_start3) && ((BallY + BallS) <= wall_y_end3)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end  
        //wall3 ball right
        if(((BallY) >= wall_y_start3) && ((BallY) <= wall_y_end3)
            && ((BallX - BallS) <= wall_x_end3) && ((BallX - BallS) >= wall_x_start3)) 
        begin 
            Ball_X_Motion_next = Ball_X_Step;
        end 

        //wall7 ball below
        if(((BallX - BallS) >= wall_x_start7) && ((BallX + BallS) <= wall_x_end7)
            && ((BallY - BallS) <= wall_y_end7) && ((BallY - BallS) >= wall_y_start7)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end  
        //wall7 ball above
        if(((BallX - BallS) >= wall_x_start7) && ((BallX + BallS) <= wall_x_end7)
            && ((BallY + BallS) >= wall_y_start7) && ((BallY + BallS) <= wall_y_end7)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end 
        //wall7 ball left
        if(((BallY) >= wall_y_start7) && ((BallY) <= wall_y_end7)
            && ((BallX + BallS) >= wall_x_start7) && ((BallX + BallS) <= wall_x_end7)) 
        begin
            Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
        end 

        //wall8 ball below
        if(((BallX - BallS) >= wall_x_start8) && ((BallX + BallS) <= wall_x_end8)
            && ((BallY - BallS) <= wall_y_end8) && ((BallY - BallS) >= wall_y_start8)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end  
        //wall8 ball above
        if(((BallX - BallS) >= wall_x_start8) && ((BallX + BallS) <= wall_x_end8)
            && ((BallY + BallS) >= wall_y_start8) && ((BallY + BallS) <= wall_y_end8)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end  
        //wall8 ball left
        if(((BallY) >= wall_y_start8) && ((BallY) <= wall_y_end8)
            && ((BallX + BallS) >= wall_x_start8) && ((BallX + BallS) <= wall_x_end8)) 
        begin
            Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
        end 

        //wall9 ball below
        if(((BallX - BallS) >= wall_x_start9) && ((BallX + BallS) <= wall_x_end9)
            && ((BallY - BallS) <= wall_y_end9) && ((BallY - BallS) >= wall_y_start9)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end  
        //wall9 ball above
        if(((BallX - BallS) >= wall_x_start9) && ((BallX + BallS) <= wall_x_end9)
            && ((BallY + BallS) >= wall_y_start9) && ((BallY + BallS) <= wall_y_end9)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end
        //wall9 ball right
        if(((BallY) >= wall_y_start9) && ((BallY) <= wall_y_end9)
            && ((BallX - BallS) <= wall_x_end9) && ((BallX - BallS) >= wall_x_start9)) 
        begin 
            Ball_X_Motion_next = Ball_X_Step;
        end

        //wall10 ball below
        if(((BallX - BallS) >= wall_x_start10) && ((BallX + BallS) <= wall_x_end10)
            && ((BallY - BallS) <= wall_y_end10) && ((BallY - BallS) >= wall_y_start10)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end  
        //wall10 ball above
        if(((BallX - BallS) >= wall_x_start10) && ((BallX + BallS) <= wall_x_end10)
            && ((BallY + BallS) >= wall_y_start10) && ((BallY + BallS) <= wall_y_end10)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end
        //wall10 ball right
        if(((BallY) >= wall_y_start10) && ((BallY) <= wall_y_end10)
            && ((BallX - BallS) <= wall_x_end10) && ((BallX - BallS) >= wall_x_start10)) 
        begin 
            Ball_X_Motion_next = Ball_X_Step;
        end

        //wall11 ball below
        if(((BallX - BallS) >= wall_x_start11) && ((BallX + BallS) <= wall_x_end11)
            && ((BallY - BallS) <= wall_y_end11) && ((BallY - BallS) >= wall_y_start11)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end 
        //wall11 ball above
        if(((BallX - BallS) >= wall_x_start11) && ((BallX + BallS) <= wall_x_end11)
            && ((BallY + BallS) >= wall_y_start11) && ((BallY + BallS) <= wall_y_end11)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end
        //wall11 ball left
        if(((BallY) >= wall_y_start11) && ((BallY) <= wall_y_end11)
            && ((BallX + BallS) >= wall_x_start11) && ((BallX + BallS) <= wall_x_end11)) 
        begin
            Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
        end 
        
        //wall12 ball below
        if(((BallX - BallS) >= wall_x_start12) && ((BallX + BallS) <= wall_x_end12)
            && ((BallY - BallS) <= wall_y_end12) && ((BallY - BallS) >= wall_y_start12)) 
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end 
        //wall12 ball above
        if(((BallX - BallS) >= wall_x_start12) && ((BallX + BallS) <= wall_x_end12)
            && ((BallY + BallS) >= wall_y_start12) && ((BallY + BallS) <= wall_y_end12)) 
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end
        //wall12 ball left
        if(((BallY) >= wall_y_start12) && ((BallY) <= wall_y_end12)
            && ((BallX + BallS) >= wall_x_start12) && ((BallX + BallS) <= wall_x_end12)) 
        begin
            Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
        end 

        
        //the location of the ball in the next frame
        Ball_X_next = (BallX + Ball_X_Motion_next);
        Ball_Y_next = (BallY + Ball_Y_Motion_next);
        /*
        //the next
        Ball_X_edge_next = Ball_X_next + edge_offset_x;
        Ball_Y_edge_next = Ball_Y_next + edge_offset_y;

        rom_address = ((Ball_X_edge_next * 640) / 640) + (((Ball_Y_edge_next * 480) / 480) * 640);
        */
end

// logic red_n, green_n, blue_n;
//     always_ff @(posedge frame_clk)
//     begin
//         red_n <= red_next;
//         green_n <= green_next;
//         blue_n <= blue_next;
//     end
        
// always_comb begin
//         if ((keycode0 == 8'h1A && (red_n == 4'h7 && green_n == 4'h6 && blue_n == 4'h3) || (red_n == 4'h6 && green_n == 4'h5 && blue_n == 4'h3))) //W
//         begin
//              Ball_Y_next = BallY;
//         end
//         //a
//         else if ((keycode0 == 8'h04 && (red_n == 4'h7 && green_n == 4'h6 && blue_n == 4'h3) || (red_n == 4'h6 && green_n == 4'h5 && blue_n == 4'h3))) //A
//         begin
//             Ball_X_next = BallX;
//         end
//         //d
//         else if ((keycode0 == 8'h07 && (red_n == 4'h7 && green_n == 4'h6 && blue_n == 4'h3) || (red_n == 4'h6 && green_n == 4'h5 && blue_n == 4'h3))) //D
//         begin
//             Ball_X_next = BallX;
//         end 
 
//  end



/*
    //collision
    //ground
    if(BallY + BallS >= wall_y_start14)
    begin
        Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
       
    end //top
    else if(BallY - BallS <= wall_y_end15)
    begin
        Ball_Y_Motion_next = Ball_Y_Step;
        // Ball_Y_Motion_next = 0;
    end //left
    else if(BallX - BallS <= wall_x_end12)
    begin
        Ball_X_Motion_next = Ball_X_Step;
        // Ball_X_Motion_next = 0;
    end //right
    else if(BallX + BallS >= wall_x_start13)
    begin
        Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
        // Ball_X_Motion_next = 0;
    end 

*/
    /*
    //wall5
    if(BallX + BallS >= wall_x_start5)
    begin
        if(BallY + BallS >= wall_y_start5)
        begin
            if(Ball_X_Motion_next == Ball_X_Step) //ball hits wall5 from the left
            begin
                Ball_X_Motion_next = (~ (Ball_X_Step) + 1'b1);
            end
            else if(Ball_Y_Motion_next == Ball_Y_Step) // ball hits wall5 from the top
            begin
                Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
            end
        end
    end 
*/
    //wall2
  /*  if((BallX - BallS <= wall_x_end5) && (BallY + BallS >= wall_y_end2) && (BallY - BallS <= wall_y_start2))
    begin
        if(Ball_Y_Motion_next == Ball_Y_Step) //ball hits wall2 from the top
        begin
            Ball_Y_Motion_next = (~ (Ball_Y_Step) + 1'b1);
        end
        else if(Ball_Y_Motion_next == (~ (Ball_Y_Step) + 1'b1)) //ball hits wall2 from the bottom
        begin
            Ball_Y_Motion_next = Ball_Y_Step;
        end
        else if(Ball_X_Motion_next == (~ (Ball_X_Step) + 1'b1)) //ball hits wall2 from the right
        begin
            Ball_X_Motion_next = Ball_X_Step;
        end
    end
    
    
    */





   
    always_ff @(posedge frame_clk) //make sure the frame clock is instantiated correctly
    begin: Move_Ball
        if (Reset)
        begin 
            Ball_Y_Motion <= 10'd0; //Ball_Y_Step;
			Ball_X_Motion <= 10'd0; //Ball_X_Step;
            
			BallY <= wg_y_start;
			BallX <= wg_x_start;

            //gameover
           // gameover <= 1'b0;
        end
        else 
        begin 

			Ball_Y_Motion <= Ball_Y_Motion_next; 
			Ball_X_Motion <= Ball_X_Motion_next; 

            BallY <= Ball_Y_next;  // Update ball position
            BallX <= Ball_X_next;
		end  
    end

// background_FBWG_rom background_FBWG_rom (
// 	.clka   (neg_frame_clk),
// 	.addra (rom_address),
// 	.douta       (rom_q),
// 	.wea(0)
// );

// background_FBWG_palette background_FBWG_palette (
// 	.index (rom_q),
// 	// .index_next (rom_q_next),
// 	.red   (red_next),
// 	.green (green_next),
// 	.blue  (blue_next)
// );
      
endmodule


