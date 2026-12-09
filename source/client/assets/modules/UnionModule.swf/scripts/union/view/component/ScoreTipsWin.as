package union.view.component
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.resources.ResourceManager;
   
   public class ScoreTipsWin extends PopUpWindow
   {
      
      public function ScoreTipsWin(param1:int = 100, param2:int = 100, param3:UISkin = null)
      {
         super(355,280);
         this.title = ResourceManager.getInstance().getString("Globalization","ScoreTipsWin.0");
         this.allowDrag = true;
         this.isLive = false;
         var _loc4_:UISkin = UIManager.getUISkin("group_bg");
         _loc4_.width = 340;
         _loc4_.height = 100;
         _loc4_.x = 3;
         _loc4_.y = 0;
         pane.addChild(_loc4_);
         var _loc5_:Label = new Label(ResourceManager.getInstance().getString("Globalization","ScoreTipsWin.2"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc5_.x = 127;
         _loc5_.y = 8;
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading4,[FilterLib.glow_0x272727]);
         _loc6_.htmlText = ResourceManager.getInstance().getString("Globalization","ScoreTipsWin.4");
         _loc6_.x = 10;
         _loc6_.y = 25;
         _loc6_.wordWrap = true;
         pane.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("group_bg");
         _loc7_.width = 340;
         _loc7_.height = 100;
         _loc7_.x = 3;
         _loc7_.y = 110;
         pane.addChild(_loc7_);
         var _loc8_:Label = new Label(ResourceManager.getInstance().getString("Globalization","ScoreTipsWin.6"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc8_.x = 110;
         _loc8_.y = 118;
         pane.addChild(_loc8_);
         var _loc9_:Label = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading4,[FilterLib.glow_0x272727]);
         _loc9_.htmlText = ResourceManager.getInstance().getString("Globalization","ScoreTipsWin.8");
         _loc9_.x = 10;
         _loc9_.y = 135;
         pane.addChild(_loc9_);
         var _loc10_:Button = new Button(ResourceManager.getInstance().getString("Globalization","ScoreTipsWin.9"),null,75);
         _loc10_.x = 130;
         _loc10_.y = 210;
         _loc10_.addEventListener(MouseEvent.CLICK,this.submitClickHandler);
         pane.addChild(_loc10_);
      }
      
      private function submitClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

