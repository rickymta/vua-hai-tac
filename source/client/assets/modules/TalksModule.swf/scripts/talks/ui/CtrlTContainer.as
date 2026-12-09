package talks.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class CtrlTContainer extends Sprite
   {
      
      public var lblTitle:Label;
      
      public function CtrlTContainer(param1:int, param2:int, param3:String)
      {
         super();
         var _loc4_:UISkin = UIManager.getUISkin("pane_bg");
         _loc4_.width = param1;
         _loc4_.height = param2;
         addChild(_loc4_);
         this.lblTitle = new Label(param3,TextFormatLib.format_0xEBCE82_12px_center,null,false);
         this.lblTitle.width = param1;
         this.lblTitle.height = 20;
         this.lblTitle.y = 1;
         addChild(this.lblTitle);
      }
   }
}

