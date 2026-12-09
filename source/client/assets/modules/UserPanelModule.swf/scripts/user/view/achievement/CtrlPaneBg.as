package user.view.achievement
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class CtrlPaneBg extends UISprite
   {
      
      private var lblTitle:Label = new Label();
      
      public function CtrlPaneBg(param1:Number, param2:Number, param3:String = "")
      {
         super();
         var _loc4_:UISkin = UIManager.getUISkin("pane_bg");
         _loc4_.width = param1;
         _loc4_.height = param2;
         this.addChild(_loc4_);
         this.lblTitle = new Label(param3,TextFormatLib.format_0xEBCE82_12px_center,null,false);
         this.lblTitle.y = 1;
         this.lblTitle.width = param1;
         addChild(this.lblTitle);
         this.title = param3;
      }
      
      public function set title(param1:String) : void
      {
         this.lblTitle.setText(param1);
      }
      
      public function get title() : String
      {
         return this.lblTitle.text;
      }
   }
}

