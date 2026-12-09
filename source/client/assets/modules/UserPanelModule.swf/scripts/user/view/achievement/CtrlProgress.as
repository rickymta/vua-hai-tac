package user.view.achievement
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   
   public class CtrlProgress extends UISprite
   {
      
      public var ico:Icon;
      
      private var lblName:Label;
      
      private var lblScore:Label;
      
      public var id:int;
      
      public var pgsb:ProgressBar;
      
      public function CtrlProgress(param1:Boolean = false)
      {
         var _loc3_:Label = null;
         var _loc4_:UISkin = null;
         var _loc5_:UISkin = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
         _loc2_.width = 50;
         _loc2_.height = 50;
         this.addChild(_loc2_);
         this.ico = new Icon();
         addChild(this.ico);
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px_center,null,false);
         this.lblName.width = 50;
         this.lblName.y = 55;
         addChild(this.lblName);
         if(param1)
         {
            _loc3_ = new Label("???",TextFormatLib.format_verdana_0xFFF5CE_12px_center,null,false);
            _loc3_.width = 50;
            _loc3_.y = 75;
            _loc3_.height = 16;
            addChild(_loc3_);
         }
         else
         {
            _loc4_ = UIManager.getUISkin("pro_blue2");
            _loc5_ = UIManager.getUISkin("pro_bg_battle");
            this.pgsb = new ProgressBar(_loc4_,null,50);
            this.pgsb.y = 80;
            this.addChild(this.pgsb);
            _loc5_.width = 50;
            _loc5_.y = 79;
            addChild(_loc5_);
         }
         this.lblScore = new Label("",TextFormatLib.format_Verdana_0xFFFF99_12px);
         this.lblScore.width = 36;
         this.lblScore.x = 10;
         this.lblScore.y = 93;
         addChild(this.lblScore);
      }
      
      public function set score(param1:int) : void
      {
         this.lblScore.text = param1.toString();
      }
      
      public function get score() : int
      {
         return int(this.lblScore.text);
      }
      
      public function set achievementName(param1:String) : void
      {
         this.lblName.text = param1;
      }
      
      public function get achievementName() : String
      {
         return this.lblName.text;
      }
   }
}

