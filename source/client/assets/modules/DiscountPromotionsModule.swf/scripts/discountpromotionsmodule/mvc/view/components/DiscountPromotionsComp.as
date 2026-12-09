package discountpromotionsmodule.mvc.view.components
{
   import discountpromotionsmodule.mvc.controller.DataCommonReadyCommand;
   import discountpromotionsmodule.mvc.controller.StartupCommand;
   import discountpromotionsmodule.mvc.model.DataProxy;
   import discountpromotionsmodule.mvc.model.ServiceProxy;
   import discountpromotionsmodule.mvc.model.vo.GoodVO;
   import discountpromotionsmodule.mvc.view.DiscountPromotionsMediator;
   import discountpromotionsmodule.mvc.view.utils.Texture;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   
   public class DiscountPromotionsComp extends PopUpWindow
   {
      
      public static const NAME:String = "discountpromotionsmodule.mvc.view.components.DiscountPromotionsComp";
      
      public static const BTN_RECHARGE:String = "btnRecharge";
      
      private var _facade:AppFacade;
      
      private var _eventEndDayCD:Label;
      
      private var _eventEndTimeCD:Label;
      
      private var _pageNav:PageNavigator;
      
      private var _list:Vector.<GoodComp>;
      
      private var _sendComp:SendComp;
      
      public function DiscountPromotionsComp()
      {
         super(746,510,UIManager.getUISkin(Texture.BG));
         this.closeBtn.x -= 5;
         this.closeBtn.y = 24;
         this.pane.x = 116;
         this.pane.y = 26;
         isLive = false;
      }
      
      override public function show(param1:Object) : void
      {
         this._setup();
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(Texture.TITLE).bitmapData,2);
         this.titleBmp.x += 40;
         this._eventEndDayCD = this.pane.addChild(new Label("",TextFormatLib.format_0xFF0000_12px)) as Label;
         this._eventEndDayCD.x = 477;
         this._eventEndDayCD.y = 138;
         this._eventEndTimeCD = this.pane.addChild(new Label("",TextFormatLib.format_0xFF0000_12px)) as Label;
         this._eventEndTimeCD.x = 541;
         this._eventEndTimeCD.y = 138;
         var _loc2_:ImgButton = this.pane.addChild(new ImgButton(UIManager.getMultiUISkin(Texture.RECHARGE))) as ImgButton;
         _loc2_.x = 513;
         _loc2_.y = 82;
         _loc2_.name = BTN_RECHARGE;
         var _loc3_:UISkin = this.pane.addChild(UIManager.getUISkin(Texture.GOODS_BG)) as UISkin;
         _loc3_.x = 7;
         _loc3_.y = 158;
         this._sendComp = new SendComp();
         this._initMVC();
      }
      
      public function eventTime(param1:String) : void
      {
         var _loc2_:Label = this.pane.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         _loc2_.text = param1;
         _loc2_.x = 36;
         _loc2_.y = 137;
      }
      
      public function initPageList(param1:int, param2:int) : void
      {
         var _loc3_:int = param1 >> 1;
         this._list = new Vector.<GoodComp>(param1,true);
         var _loc4_:int = 0;
         while(_loc4_ < param1)
         {
            this._list[_loc4_] = this.pane.addChild(new GoodComp()) as GoodComp;
            this._list[_loc4_].x = 16 + int(_loc4_ % _loc3_) * (this._list[_loc4_].width - 2);
            this._list[_loc4_].y = 170 + int(_loc4_ / _loc3_) * (this._list[_loc4_].height + 1);
            this._list[_loc4_].visible = false;
            _loc4_++;
         }
         this._pageNav = this.pane.addChild(new PageNavigator()) as PageNavigator;
         this._pageNav.x = 266;
         this._pageNav.y = 436;
         this._pageNav.totalPage = param2;
      }
      
      public function currentPageList(param1:Vector.<GoodVO>, param2:int) : void
      {
         var _loc3_:int = int(this._list.length);
         var _loc4_:int = int(param1.length);
         var _loc5_:* = int(param2 * _loc3_);
         if(_loc5_ > _loc4_)
         {
            _loc5_ = _loc4_;
         }
         var _loc6_:int = --_loc5_ % _loc3_;
         var _loc7_:* = int(_loc3_ - 1);
         while(_loc7_ > -1)
         {
            if(_loc7_ > _loc6_)
            {
               this._list[_loc7_].visible = false;
            }
            else
            {
               this._list[_loc7_].updateData(param1[_loc5_--]);
               this._list[_loc7_].visible = true;
            }
            _loc7_--;
         }
         this._pageNav.currentPage = param2;
      }
      
      public function updateGoodComp(param1:GoodVO) : void
      {
         var _loc2_:GoodComp = null;
         var _loc3_:* = int(this._list.length - 1);
         while(_loc3_ > -1)
         {
            _loc2_ = this._list[_loc3_];
            if(Boolean(_loc2_.visible) && this._list[_loc3_].data.id == param1.id)
            {
               _loc2_.data = param1;
               break;
            }
            _loc3_--;
         }
      }
      
      public function openSendComp(param1:GoodVO, param2:String) : void
      {
         this._sendComp.updateData(param1,param2);
         PopUpCenter.addPopUp(SendComp.NAME,this._sendComp,true,true);
      }
      
      public function eventEndTimeCD(param1:Array) : void
      {
         this._eventEndDayCD.text = param1[0];
         this._eventEndTimeCD.text = param1[1] + param1[2] + param1[3];
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         this._facade.removeMediator(DiscountPromotionsMediator.NAME);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         if(this._sendComp)
         {
            this._sendComp.isLive = false;
            if(this._sendComp.isShow)
            {
               this._sendComp.close();
            }
            else
            {
               this._sendComp.dispose();
            }
         }
      }
      
      public function get pageNav() : PageNavigator
      {
         return this._pageNav;
      }
      
      public function get list() : Vector.<GoodComp>
      {
         return this._list;
      }
      
      public function get sendComp() : SendComp
      {
         return this._sendComp;
      }
   }
}

