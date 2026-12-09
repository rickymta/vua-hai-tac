package allBlue.view.fish
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.view.component.FishInfoItem;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   
   public class AppreciateFishWin extends PopUpWindow
   {
      
      public static const NAME:String = "AppreciateFishWin";
      
      private var _scrollPane:ScrollPane;
      
      private var _fishItemCon:Sprite;
      
      public function AppreciateFishWin()
      {
         super(427,384);
         this.isLive = true;
         this.setTitleImageData(UIManager.getUISkin("fishTitle").bitmapData);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc7_:FishInfoItem = null;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc1_:UISkin = UIManager.getUISkin("fishAppBg");
         _loc1_.x = 6;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_vertical");
         _loc2_.x = 84;
         _loc2_.y = 29;
         _loc2_.height = 292;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical");
         _loc3_.x = 241;
         _loc3_.y = 29;
         _loc3_.height = 292;
         pane.addChild(_loc3_);
         this._fishItemCon = new Sprite();
         pane.addChild(this._fishItemCon);
         this._scrollPane = new ScrollPane(396,284);
         this._scrollPane.x = 6;
         this._scrollPane.y = 30;
         pane.addChild(this._scrollPane);
         this._scrollPane.addToPane(this._fishItemCon);
         var _loc4_:Array = AllBlueManager.instance.getAppFishIds();
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new FishInfoItem();
            _loc8_ = int(_loc4_[_loc6_].split("|")[0]);
            _loc9_ = _loc4_[_loc6_].split("|")[1];
            _loc7_.setData(_loc8_,_loc9_);
            _loc7_.y = _loc6_ * 56;
            this._fishItemCon.addChild(_loc7_);
            _loc6_++;
         }
      }
      
      override public function get posHeight() : Number
      {
         return 430;
      }
   }
}

