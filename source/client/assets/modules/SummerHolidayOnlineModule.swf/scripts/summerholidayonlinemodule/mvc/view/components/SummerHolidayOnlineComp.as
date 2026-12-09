package summerholidayonlinemodule.mvc.view.components
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import summerholidayonlinemodule.mvc.controller.DataCommonReadyCommand;
   import summerholidayonlinemodule.mvc.controller.StartupCommand;
   import summerholidayonlinemodule.mvc.model.DataProxy;
   import summerholidayonlinemodule.mvc.model.ServiceProxy;
   import summerholidayonlinemodule.mvc.model.vo.RewardVO;
   import summerholidayonlinemodule.mvc.view.SummerHolidayOnlineMediator;
   import summerholidayonlinemodule.mvc.view.utils.GL;
   import summerholidayonlinemodule.mvc.view.utils.Texture;
   
   public class SummerHolidayOnlineComp extends PopUpWindow
   {
      
      public static const NAME:String = "summerholidayonlinemodule.mvc.view.components.SummerHolidayOnlineComp";
      
      public static const BTN_RECEIVE_ALL:String = "btnReceiveAll";
      
      private var _facade:AppFacade;
      
      private var _titleState:Vector.<UISprite>;
      
      private var _list:Vector.<RewardComp>;
      
      private var _all:Button;
      
      public function SummerHolidayOnlineComp()
      {
         super(530,528);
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
         var _loc9_:UISkin = null;
         var _loc10_:UISprite = null;
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(Texture.TITLE).bitmapData,-10);
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         _loc2_.x = 5;
         _loc2_.y = 28;
         _loc2_.setSize(520,90);
         this._titleState = new Vector.<UISprite>(3,true);
         var _loc3_:* = 2;
         while(_loc3_ > -1)
         {
            this._titleState[_loc3_] = addChild(new UISprite()) as UISprite;
            if(_loc3_ == 0)
            {
               _loc9_ = this._titleState[0].addChild(UIManager.getUISkin(Texture.TITLE_CD)) as UISkin;
               _loc10_ = this._titleState[0].addChild(new UISprite()) as UISprite;
               _loc10_.x = _loc9_.width;
               _loc10_.y = 2;
               this.updateCD("00:00:00",false);
            }
            else if(_loc3_ == 1)
            {
               this._titleState[1].addChild(UIManager.getUISkin(Texture.TITLE_CAN_REWARD)) as UISkin;
            }
            else if(_loc3_ == 2)
            {
               this._titleState[2].addChild(UIManager.getUISkin(Texture.TITLE_REWARDED)) as UISkin;
            }
            this._titleState[_loc3_].visible = false;
            this._titleState[_loc3_].x = this.width - this._titleState[_loc3_].width >> 1;
            this._titleState[_loc3_].y = 42;
            _loc3_--;
         }
         var _loc4_:UISkin = addChild(UIManager.getUISkin(Texture.INTRO_SMALL_BG)) as UISkin;
         _loc4_.x = 8;
         _loc4_.y = 117;
         _loc4_.setSize(515,354);
         var _loc5_:UISkin = addChild(UIManager.getUISkin(Texture.TITLE_REWARD_1)) as UISkin;
         _loc5_.x = 14;
         _loc5_.y = 126;
         var _loc6_:UISkin = addChild(UIManager.getUISkin(Texture.TITLE_REWARD_2)) as UISkin;
         _loc6_.x = 220;
         _loc6_.y = 126;
         var _loc7_:UISkin = addChild(UIManager.getUISkin(Texture.LINE_V)) as UISkin;
         _loc7_.x = 106;
         _loc7_.y = 118;
         _loc7_ = addChild(UIManager.getUISkin(Texture.LINE_V)) as UISkin;
         _loc7_.x = 418;
         _loc7_.y = 118;
         var _loc8_:Label = addChild(new Label(GL.INFO,TextFormatLib.format_0xFF0000_12px)) as Label;
         _loc8_.x = this.width - _loc8_.width >> 1;
         _loc8_.y = 488;
         this._all = addChild(new Button(GL.RECEIVE_ALL,null,70,UIManager.getMultiUISkin(Texture.BUTTON_BIG))) as Button;
         this._all.x = 430;
         this._all.y = 483;
         this._all.name = BTN_RECEIVE_ALL;
         this._initMVC();
      }
      
      public function eventTime(param1:String) : void
      {
         var _loc2_:UISprite = addChild(new UISprite()) as UISprite;
         var _loc3_:Label = _loc2_.addChild(new Label(GL.TIME_TITLE + ": ",TextFormatLib.format_0x00FF00_12px)) as Label;
         var _loc4_:Label = _loc2_.addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px)) as Label;
         _loc4_.x = _loc3_.width;
         _loc4_.y = 0;
         _loc4_.htmlText = param1;
         _loc4_.width = _loc4_.textWidth;
         _loc2_.x = this.width - _loc2_.width >> 1;
         _loc2_.y = 76;
      }
      
      public function updateCD(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:UISkin = null;
         var _loc5_:UISkin = null;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc3_:UISprite = this._titleState[0].getChildAt(1) as UISprite;
         _loc3_.visible = param2;
         _loc3_.dispose();
         _loc8_ = 0;
         while(_loc8_ < 8)
         {
            _loc7_ = param1.charAt(_loc8_);
            if(_loc7_ == ":")
            {
               _loc6_ = Texture.COLON;
            }
            else
            {
               _loc6_ = Texture.NUM + _loc7_;
            }
            _loc4_ = _loc3_.addChild(UIManager.getUISkin(_loc6_)) as UISkin;
            _loc4_.y = -2;
            if(_loc8_)
            {
               _loc5_ = _loc3_.getChildAt(_loc8_ - 1) as UISkin;
               _loc4_.x = _loc5_.x + 15;
            }
            _loc8_++;
         }
      }
      
      public function updateTitleState(param1:int) : void
      {
         var _loc2_:* = 2;
         while(_loc2_ > -1)
         {
            if(_loc2_ == param1)
            {
               this._titleState[_loc2_].visible = true;
            }
            else
            {
               this._titleState[_loc2_].visible = false;
            }
            _loc2_--;
         }
         if(param1 == 2)
         {
            this._all.visible = false;
         }
      }
      
      public function initReward(param1:Vector.<RewardVO>, param2:int) : void
      {
         var _loc6_:RewardComp = null;
         var _loc3_:ScrollPane = addChild(new ScrollPane(498,284)) as ScrollPane;
         _loc3_.x = 18;
         _loc3_.y = 165;
         var _loc4_:UISprite = new UISprite();
         _loc3_.addToPane(_loc4_);
         var _loc5_:int = int(param1.length);
         this._list = new Vector.<RewardComp>();
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = _loc4_.addChild(new RewardComp()) as RewardComp;
            _loc6_.updateData(param1[_loc7_],param2);
            _loc6_.y = _loc7_ * 57;
            this._list[_loc7_] = _loc6_;
            _loc7_++;
         }
      }
      
      public function updateRewarded(param1:Vector.<RewardVO>) : void
      {
         var _loc2_:* = int(this._list.length - 1);
         while(_loc2_ > -1)
         {
            this._list[_loc2_].updateRewarded(param1[_loc2_]);
            _loc2_--;
         }
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         this._facade.removeMediator(SummerHolidayOnlineMediator.NAME);
         this._facade.removeProxy(ServiceProxy.NAME);
         if(!this._titleState[0].visible)
         {
            this._facade.removeProxy(DataProxy.NAME);
         }
      }
      
      public function get list() : Vector.<RewardComp>
      {
         return this._list;
      }
   }
}

