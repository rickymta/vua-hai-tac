package game.modules.seaSoul.view
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.seaSoul.view.component.SeaSoulPreviewItem;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class SeaSoulPreviewWin extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.seaSoul.view.SeaSoulPreviewWin";
      
      private var _palaceInfoContainer:Sprite;
      
      public function SeaSoulPreviewWin()
      {
         super(525,440);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("seaSoulPreviewTitle").bitmapData);
         this.initUI();
      }
      
      private function initUI() : void
      {
         pane.x = 10;
         var _loc1_:UISkin = UIManager.getUISkin("intro_bg");
         _loc1_.setSize(504,387);
         pane.addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("seaSoul.43"),TextFormatLib.format_0xebce82_12px,null,true);
         _loc3_.y = 4;
         _loc3_.width = 105;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 104;
         _loc4_.y = _loc3_.y;
         _loc2_.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("seaSoul.44"),TextFormatLib.format_0xebce82_12px,null,true);
         _loc5_.x = _loc4_.x + _loc4_.width;
         _loc5_.y = _loc4_.y;
         _loc5_.width = 390;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc5_);
         var _loc6_:ScrollPane = new ScrollPane(490,340);
         _loc6_.x = 8;
         _loc6_.y = 34;
         pane.addChild(_loc6_);
         this._palaceInfoContainer = new Sprite();
         _loc6_.addToPane(this._palaceInfoContainer);
         this.setPalaceInfoData();
      }
      
      private function setPalaceInfoData() : void
      {
         var _loc4_:XML = null;
         var _loc5_:SeaSoulPreviewItem = null;
         var _loc1_:XML = XmlManager.getXml("palaceBig");
         var _loc2_:int = 0;
         var _loc3_:Number = 0;
         for each(_loc4_ in _loc1_.children())
         {
            _loc5_ = new SeaSoulPreviewItem();
            _loc5_.setLabelData(int(_loc4_.@id));
            _loc5_.y = _loc3_;
            _loc3_ += _loc5_.bg.height + 6;
            this._palaceInfoContainer.addChild(_loc5_);
            _loc2_++;
         }
      }
      
      override public function get posHeight() : Number
      {
         return 440;
      }
   }
}

