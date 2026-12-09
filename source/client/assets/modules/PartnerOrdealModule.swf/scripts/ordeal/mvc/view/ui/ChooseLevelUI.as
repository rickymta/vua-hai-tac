package ordeal.mvc.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import ordeal.mvc.data.LevelInfo;
   import util.Globalization;
   
   public class ChooseLevelUI extends UISprite
   {
      
      private static const SLOT_NUM_MAX:int = 5;
      
      private var _prizeBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _prizeDataArr:Array = [];
      
      private var _list:Array;
      
      private var _currIndex:int;
      
      private var _tipSpt:UISprite;
      
      public function ChooseLevelUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:Sprite = null;
         var _loc6_:ImgButton = null;
         var _loc1_:UISkin = UIManager.getUISkin("bg_levelUI");
         _loc1_.setSize(521,95);
         _loc1_.x = -127;
         _loc1_.y = -9;
         this.addChild(_loc1_);
         this._prizeBox = new UIBox();
         this._prizeBox.rowSpace = 20;
         this._prizeBox.x = -35;
         this._prizeBox.y = 7;
         this.addChild(this._prizeBox);
         this._horPage = new BigPageNavigator(412,45,UIManager.getMultiUISkin("btn_level_left"),UIManager.getMultiUISkin("btn_level_right"));
         this.addChild(this._horPage);
         this._horPage.x = -94;
         this._horPage.y = 7;
         this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         this._list = [];
         var _loc2_:int = LevelInfo.getInstance().tollgate();
         var _loc3_:int = 1;
         while(_loc3_ <= _loc2_)
         {
            _loc5_ = new Sprite();
            _loc6_ = new ImgButton(UIManager.getMultiUISkin("btn_level_" + _loc3_));
            _loc5_.addChild(_loc6_);
            _loc5_.name = "Level_" + _loc3_;
            _loc5_.addEventListener(MouseEvent.CLICK,this.onSelecteHandler);
            this._list.push(_loc5_);
            _loc5_.buttonMode = true;
            this._prizeBox.addChild(_loc5_);
            _loc3_++;
         }
         this._currIndex = 0;
         var _loc4_:Label = new Label(Globalization.getString("pertnerOrdeal.31"),TextFormatLib.gold_12px);
         this.addChild(_loc4_);
         _loc4_.x = 55;
         _loc4_.y = 60;
         this._tipSpt = new UISprite();
         this._tipSpt.buttonMode = true;
         this.addChild(this._tipSpt);
         this._tipSpt.graphics.beginFill(0,0);
         this._tipSpt.graphics.drawRect(0,0,52,52);
         this._tipSpt.graphics.endFill();
         this._tipSpt.setToolTip(Globalization.getString("pertnerOrdeal.26"));
      }
      
      public function setData(param1:int) : void
      {
         var _loc2_:int = param1 / 5 + 1;
         this._horPage.init(_loc2_,Math.ceil(this._list.length / SLOT_NUM_MAX));
         this.updataPage(this._horPage.currentPage);
      }
      
      protected function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.updataPage(this._horPage.currentPage);
      }
      
      private function updataPage(param1:uint) : void
      {
         var _loc5_:Sprite = null;
         var _loc6_:int = 0;
         while(this._prizeBox.numChildren)
         {
            this._prizeBox.removeChildAt(0);
         }
         var _loc2_:int = (param1 - 1) * SLOT_NUM_MAX;
         var _loc3_:int = Math.min(param1 * SLOT_NUM_MAX,this._list.length);
         var _loc4_:int = _loc2_;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._list[_loc4_];
            this._prizeBox.addChild(_loc5_);
            _loc4_++;
         }
         if(LevelInfo.getInstance().pertnerData)
         {
            _loc6_ = LevelInfo.getInstance().pertnerData.maxPass + 1;
            if(_loc6_ < this._list.length - 1 && _loc6_ >= _loc2_ && _loc6_ < _loc3_)
            {
               this._tipSpt.visible = true;
               this._tipSpt.x = this._prizeBox.x + _loc6_ % 5 * 72;
               this._tipSpt.y = 8;
            }
            else
            {
               this._tipSpt.visible = false;
            }
         }
      }
      
      protected function onSelecteHandler(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = param1.currentTarget as Sprite;
         var _loc3_:int = int(_loc2_.name.replace("Level_","")) - 1;
         this._currIndex = _loc3_;
         AppFacade.instance.sendNotification(NoticeConst.SC_PERTNERORDEAL_LEVEL_INIT,{"level":_loc3_});
      }
      
      private function updateState(param1:int) : void
      {
         var _loc3_:Sprite = null;
         var _loc2_:int = 0;
         while(_loc2_ < this._list.length)
         {
            _loc3_ = this._list[_loc2_];
            if(_loc2_ > param1)
            {
               _loc3_.mouseEnabled = _loc3_.mouseChildren = false;
               _loc3_.filters = [FilterLib.enbaleFilter];
            }
            else
            {
               _loc3_.mouseEnabled = _loc3_.mouseChildren = true;
               _loc3_.filters = null;
            }
            _loc2_++;
         }
      }
      
      public function setSelectedIndex(param1:int) : void
      {
         var _loc2_:Sprite = null;
         if(this._list[param1])
         {
            _loc2_ = this._list[param1];
            _loc2_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         this.updateState(param1);
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Sprite = null;
         if(this._list)
         {
            while(this._prizeBox.numChildren)
            {
               this._prizeBox.removeChildAt(0);
            }
            _loc1_ = 0;
            while(_loc1_ < this._list.length)
            {
               _loc2_ = this._list[_loc1_];
               _loc2_.removeEventListener(MouseEvent.CLICK,this.onSelecteHandler);
               _loc2_ = null;
               _loc1_++;
            }
            this._list = null;
         }
         super.dispose();
      }
   }
}

