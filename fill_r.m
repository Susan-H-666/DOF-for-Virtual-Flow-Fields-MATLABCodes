function fill_r(ax,o,r,color,width, tran)
 alpha = 0:pi/20:2*pi;    
 x = o(1) +  r*cos(alpha); 
 y = o(2) +  r*sin(alpha); 
 fill(ax,x,y,'c','FaceColor',color,'LineWidth',width,'FaceAlpha',tran) 