package splitEquip.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SplitEquipDesc extends PopUpWindow
   {
      
      public static const NAME:String = "splitEquip.view.SplitEquipDesc";
      
      public function SplitEquipDesc()
      {
         super(350,180);
         setTitleImageData(AssetManager.getImgData("title_shuoming"));
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 5;
         _loc1_.y = 2;
         _loc1_.setSize(332,104);
         pane.addChild(_loc1_);
         var _loc2_:Label = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 20;
         _loc2_.y = 12;
         _loc2_.multiline = true;
         _loc2_.wordWrap = true;
         _loc2_.width = 314;
         _loc2_.htmlText = Globalization.getString("split.7");
         pane.addChild(_loc2_);
         var _loc3_:Button = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,78,UIManager.getMultiUISkin("button_big"));
         _loc3_.x = 130;
         _loc3_.y = 108;
         pane.addChild(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.okHander);
      }
      
      private function okHander(param1:MouseEvent) : void
      {
         close();
      }
   }
}

