package peakedness.mvc.view.win
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PeakednessBoxAwardWin extends PopUpWindow
   {
      
      protected var label:Label;
      
      protected var okBtn:Button;
      
      protected var noBtn:Button;
      
      private var _okFn:Function;
      
      private var noFn:Function;
      
      private var textBg:UISkin;
      
      private var _titleBg:UISkin;
      
      private var _title1:Label;
      
      private var _title2:Label;
      
      private var _star:UISkin;
      
      private var _typeContainer:Sprite;
      
      private var _itemBg:UISkin;
      
      private var _itemContainer:Sprite;
      
      private var _getBtn:Button;
      
      private var _isFullBag:Boolean;
      
      public function PeakednessBoxAwardWin(param1:Function = null, param2:Function = null, param3:int = 0, param4:int = 359, param5:int = 185)
      {
         super(param4,param5);
         this.isLive = true;
         this.title = Globalization.getString("copyPrize.25");
         this._okFn = param1;
         this.init();
         this.x = 230;
         this.y = 237;
         this._getBtn.addEventListener(MouseEvent.CLICK,this.doOk);
      }
      
      private function init() : void
      {
         var _loc1_:UISprite = new UISprite();
         this.addChild(_loc1_);
         _loc1_.x = 4;
         _loc1_.y = 27;
         this._titleBg = UIManager.getUISkin("areaBack");
         this._titleBg.width = 350;
         this._titleBg.height = 25;
         this._titleBg.y = 11;
         _loc1_.addChild(this._titleBg);
         this._star = UIManager.getUISkin("star");
         this._star.x = 350 - this._star.width >> 1;
         this._star.y = 11;
         _loc1_.addChild(this._star);
         this._title1 = new Label("",TextFormatLib.format_0x00A8FF_12px);
         this._title1.y = 13;
         _loc1_.addChild(this._title1);
         this._title2 = new Label(Globalization.getString("copyPrize.17"),TextFormatLib.format_0x00A8FF_12px);
         this._title2.x = this._star.x + this._star.width;
         this._title2.y = 13;
         _loc1_.addChild(this._title2);
         this._typeContainer = new Sprite();
         this._typeContainer.x = 20;
         this._typeContainer.y = 60;
         _loc1_.addChild(this._typeContainer);
         this._itemBg = UIManager.getUISkin("group_bg");
         this._itemBg.x = 14;
         this._itemBg.y = 40;
         this._itemBg.width = 323;
         this._itemBg.height = 73;
         _loc1_.addChild(this._itemBg);
         this._itemContainer = new Sprite();
         this._itemContainer.x = 25;
         this._itemContainer.y = 52;
         _loc1_.addChild(this._itemContainer);
         this._getBtn = new Button(Globalization.getString("copyPrize.22"),null,76,UIManager.getMultiUISkin("btn_topMenu"));
         this._getBtn.x = 350 - this._getBtn.width >> 1;
         this._getBtn.y = 122;
         this._getBtn.setTextOffset(0,-3);
         _loc1_.addChild(this._getBtn);
      }
      
      public function setBoxPrizeInfo(param1:Object, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Slot = null;
         var _loc7_:SlotTemplete = null;
         var _loc8_:Object = null;
         this._title1.text = StringUtil.substitute(Globalization.getString("copyPrize.23"),param1.needStar);
         this._title1.x = this._star.x - this._title1.width;
         var _loc3_:Array = [];
         this.clearAllChild(this._itemContainer);
         if(param1.itemId.length != 0)
         {
            _loc4_ = int(param1.itemId.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = new Slot();
               _loc6_.x = _loc5_ * 64;
               _loc7_ = new SlotTemplete();
               _loc7_.tempID = param1.itemId[_loc5_].item_template_id;
               _loc7_.num = param1.itemId[_loc5_].item_num;
               _loc6_.setItem(_loc7_,false,false,false,false);
               this._itemContainer.addChild(_loc6_);
               _loc8_ = new Object();
               _loc8_.itemTempId = param1.itemId[_loc5_].item_template_id;
               _loc8_.num = int(param1.itemId[_loc5_].item_num);
               _loc3_.push(_loc8_);
               _loc5_++;
            }
         }
         this._isFullBag = MainData.getInstance().bagData.userBag.checkBagIsFull(_loc3_);
         this._itemContainer.x = this._itemBg.x + (this._itemBg.width - this._itemContainer.width) / 2;
         if(!param2)
         {
            this._getBtn.enabled = false;
         }
         else
         {
            this._getBtn.enabled = true;
         }
      }
      
      private function getPrizeHandler(param1:Event) : void
      {
         this.dispatchEvent(param1);
      }
      
      public function setGetBtn() : void
      {
      }
      
      override protected function onExitBtnClick(param1:Event) : void
      {
         super.onExitBtnClick(param1);
      }
      
      private function doOk(param1:Event) : void
      {
         if(this._isFullBag)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakedness.54"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         this._okFn && this._okFn();
         this.close();
      }
      
      private function doNo(param1:Event) : void
      {
         this.noFn && this.noFn();
         this.close();
      }
   }
}

