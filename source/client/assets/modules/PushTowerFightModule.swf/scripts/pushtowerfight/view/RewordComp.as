package pushtowerfight.view
{
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class RewordComp extends PopUpWindow
   {
      
      public static const WIDTH:int = 640;
      
      public static const HEIGHT:int = 530;
      
      private var _prizeUI:ActivityPrizeUI;
      
      public function RewordComp()
      {
         super(WIDTH,HEIGHT);
         isLive = true;
         setTitleImageData(UIManager.getUISkin("stridePrizeTitle").bitmapData,-30);
         var _loc1_:Label = addChild(new Label("",TextFormatLib.format_0xFF0000_12px)) as Label;
         _loc1_.x = 3;
         _loc1_.y = 40;
         _loc1_.htmlText = Globalization.getString("PushTowerFightTuituPan.6");
         _loc1_.width = 625;
         _loc1_.autoSize = TextFieldAutoSize.CENTER;
         this._prizeUI = new ActivityPrizeUI("intro_small_bg");
         this._prizeUI.x = 3;
         this._prizeUI.y = 50;
         pane.addChild(this._prizeUI);
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
      
      public function get prizeUI() : ActivityPrizeUI
      {
         return this._prizeUI;
      }
   }
}

