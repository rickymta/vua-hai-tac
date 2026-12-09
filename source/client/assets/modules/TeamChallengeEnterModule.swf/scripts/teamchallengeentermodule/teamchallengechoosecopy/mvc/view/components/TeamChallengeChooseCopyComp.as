package teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components
{
   import flash.events.Event;
   import game.data.AbyssCopysData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.controller.StartupCommand;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.view.TeamChallengeChooseCopyMediator;
   import teamchallengeentermodule.utils.Texture;
   
   public class TeamChallengeChooseCopyComp extends PopUpWindow
   {
      
      private var _facade:AppFacade;
      
      private var _pageNav:PageNavigator;
      
      private var _list:Vector.<CopySummaryComp>;
      
      public function TeamChallengeChooseCopyComp()
      {
         super(680,465);
         isLive = false;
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
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_STARTUP,NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         this._facade.removeMediator(TeamChallengeChooseCopyMediator.NAME);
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
         setTitleImageData(UIManager.getUISkin(Texture.TITLE_CHOOSE_COPY).bitmapData);
         this._pageNav = addChild(new PageNavigator()) as PageNavigator;
         this._pageNav.x = 295;
         this._pageNav.y = 436;
         this._pageNav.visible = false;
         this._initMVC();
      }
      
      public function initPageList(param1:int, param2:int) : void
      {
         var _loc3_:int = param1 >> 1;
         this._list = new Vector.<CopySummaryComp>(param1,true);
         var _loc4_:int = 0;
         while(_loc4_ < param1)
         {
            this._list[_loc4_] = addChild(new CopySummaryComp()) as CopySummaryComp;
            this._list[_loc4_].x = 10 + int(_loc4_ % _loc3_) * (this._list[_loc4_].width + 5);
            this._list[_loc4_].y = 40 + int(_loc4_ / _loc3_) * (this._list[_loc4_].height + 5);
            this._list[_loc4_].visible = false;
            _loc4_++;
         }
         this._pageNav.totalPage = param2;
         this._pageNav.visible = true;
      }
      
      public function currentPageList(param1:Vector.<AbyssCopysData>, param2:int) : void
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
               this._list[_loc7_].setData(param1[_loc5_--]);
               this._list[_loc7_].visible = true;
            }
            _loc7_--;
         }
         this._pageNav.currentPage = param2;
      }
      
      public function get pageNav() : PageNavigator
      {
         return this._pageNav;
      }
   }
}

