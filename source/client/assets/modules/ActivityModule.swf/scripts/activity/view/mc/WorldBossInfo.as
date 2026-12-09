package activity.view.mc
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class WorldBossInfo extends PopUpWindow
   {
      
      public static const NAME:String = "WorldBossInfo";
      
      public function WorldBossInfo()
      {
         super(330,305);
         this.setTitleImageData(UIManager.getUISkin("title_shuoming").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.width = 310;
         _loc1_.height = 220;
         _loc1_.x = 5;
         pane.addChild(_loc1_);
         var _loc2_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc2_.leading = 3.5;
         var _loc3_:Label = new Label("",_loc2_,[FilterLib.glow_0x272727],false);
         _loc2_.leading = 0;
         _loc3_.width = 290;
         _loc3_.height = 210;
         _loc3_.wordWrap = true;
         _loc3_.x = 13;
         _loc3_.y = 10;
         _loc3_.htmlText = Globalization.huodonginfo;
         pane.addChild(_loc3_);
         var _loc4_:Button = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         _loc4_.x = 125;
         _loc4_.y = 230;
         _loc4_.addEventListener(MouseEvent.CLICK,this.onOKBtnClickHandler);
         pane.addChild(_loc4_);
      }
      
      private function onOKBtnClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

