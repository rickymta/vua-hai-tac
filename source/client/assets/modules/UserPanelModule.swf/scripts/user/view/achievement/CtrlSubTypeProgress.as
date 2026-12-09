package user.view.achievement
{
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   
   public class CtrlSubTypeProgress extends UISprite
   {
      
      public var ico:Icon;
      
      public var progressBar:ProgressBar;
      
      public var lblName:Label;
      
      public var lblScore:Label;
      
      public var id:int;
      
      public function CtrlSubTypeProgress()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("dark_bg");
         _loc1_.width = 490;
         _loc1_.height = 80;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
         _loc2_.width = 50;
         _loc2_.height = 50;
         _loc2_.x = 15;
         _loc2_.y = 15;
         this.addChild(_loc2_);
         this.ico = new Icon();
         this.ico.x = 15;
         this.ico.y = 15;
         addChild(this.ico);
         var _loc3_:UISkin = UIManager.getUISkin("pro_achieve_bg");
         _loc3_.x = 90;
         _loc3_.y = 42;
         _loc3_.width = 355;
         addChild(_loc3_);
         this.progressBar = new ProgressBar(UIManager.getUISkin("pro_blue2"),null,345);
         this.progressBar.x = 95;
         this.progressBar.y = 46;
         this.addChild(this.progressBar);
         this.lblName = new Label();
         this.lblName.y = 10;
         addChild(this.lblName);
         this.lblScore = new Label("",TextFormatLib.format_Verdana_0xFFFF99_18px);
         this.lblScore.y = 8;
         this.lblScore.x = 410;
         addChild(this.lblScore);
         var _loc4_:UISkin = UIManager.getUISkin("achievementScoreArrow");
         _loc4_.x = 380;
         _loc4_.y = 10;
         this.addChild(_loc4_);
      }
      
      public function set score(param1:int) : void
      {
         this.lblScore.text = param1.toString();
      }
      
      public function get score() : int
      {
         return int(this.lblScore.text);
      }
      
      public function get subName() : String
      {
         return this.lblName.text;
      }
      
      public function set subName(param1:String) : void
      {
         this.lblName.text = param1;
         this.lblName.width = 490;
         this.lblName.autoSize = TextFieldAutoSize.NONE;
         this.lblName.setTextFormat(TextFormatLib.format_0xffb932_12px_center);
      }
   }
}

