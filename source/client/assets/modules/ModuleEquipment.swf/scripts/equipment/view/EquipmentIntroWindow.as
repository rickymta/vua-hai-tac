package equipment.view
{
   import equipment.data.SmeltManager;
   import equipment.view.ui.intro.GradeIntroItem;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class EquipmentIntroWindow extends PopUpWindow
   {
      
      public static const NAME:String = "EquipmentIntroWindow";
      
      private var _gradeInfoContainer:Sprite;
      
      private var _gradeArr:Array = [];
      
      public function EquipmentIntroWindow()
      {
         super(525,440);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_smeltIntro").bitmapData);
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
         var _loc3_:Label = new Label(Globalization.getString("equipment.64"),TextFormatLib.format_0xebce82_14px,null,true);
         _loc3_.y = 4;
         _loc3_.width = 90;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 104;
         _loc4_.y = _loc3_.y;
         _loc2_.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("equipment.65"),TextFormatLib.format_0xebce82_14px,null,true);
         _loc5_.x = _loc4_.x + _loc4_.width;
         _loc5_.y = _loc4_.y;
         _loc5_.width = 192;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc6_.x = 289;
         _loc6_.y = _loc3_.y;
         _loc2_.addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("equipment.66"),TextFormatLib.format_0xebce82_14px,null,true);
         _loc7_.x = _loc6_.x + _loc6_.width;
         _loc7_.y = _loc4_.y;
         _loc7_.width = 192;
         _loc7_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc7_);
         var _loc8_:ScrollPane = new ScrollPane(490,340);
         _loc8_.x = 8;
         _loc8_.y = 34;
         pane.addChild(_loc8_);
         this._gradeInfoContainer = new Sprite();
         _loc8_.addToPane(this._gradeInfoContainer);
         this.setGradeInfoData(SmeltManager.getGradeInfo());
      }
      
      private function setGradeInfoData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:GradeIntroItem = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         if(param1 != null && param1.length != 0)
         {
            _loc2_ = int(param1.length);
            _loc5_ = 0;
            while(_loc5_ < _loc2_)
            {
               _loc4_ = param1[_loc5_];
               _loc3_ = this._gradeArr[_loc5_] ? this._gradeArr[_loc5_] : new GradeIntroItem(_loc4_.grade,_loc4_.quality,_loc4_.ringItemArr,_loc4_.magicItemArr);
               _loc3_.y = 115 * _loc5_;
               this._gradeArr.push(_loc3_);
               this._gradeInfoContainer.addChild(_loc3_);
               _loc5_++;
            }
         }
      }
      
      override public function get posHeight() : Number
      {
         return 440;
      }
   }
}

