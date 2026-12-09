package matchBall.view
{
   import flash.display.MovieClip;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class Piece extends MovieClip
   {
      
      public var type:int;
      
      public var col:int;
      
      public var row:int;
      
      public var selectBg:UISkin;
      
      public var ballSkin:UISkin;
      
      public var selectType:int = 0;
      
      private var imgType:int;
      
      public var moveEffectMC:MovieClip;
      
      public function Piece(param1:int)
      {
         super();
         this.imgType = param1;
         this.selectBg = UIManager.getUISkin("selected_general");
         this.selectBg.x = 30;
         this.selectBg.y = 25;
         this.selectBg.width = 48;
         this.selectBg.height = 48;
         this.ballSkin = UIManager.getUISkin("elementBall" + this.imgType);
         this.ballSkin.x = 30;
         this.ballSkin.y = 25;
         addChild(this.ballSkin);
      }
   }
}

