package teamchallengeentermodule.teamchallengechoosecopy.mvc.view
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.data.ModuleData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components.CopySummaryComp;
   import teamchallengeentermodule.teamchallengechoosecopy.mvc.view.components.TeamChallengeChooseCopyComp;
   import util.openModule;
   
   public class TeamChallengeChooseCopyMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "teamchallengeentermodule.teamchallengechoosecopy.mvc.view.TeamChallengeChooseCopyMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function TeamChallengeChooseCopyMediator(param1:TeamChallengeChooseCopyComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         ModuleData.abyssCopysCS();
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.initPageList(ModuleData.singlePageShowMax,ModuleData.totalPages);
               if(ModuleData.backPage)
               {
                  this.comp.currentPageList(ModuleData.abyssCopys,ModuleData.backPage);
               }
               else
               {
                  this.comp.currentPageList(ModuleData.abyssCopys,ModuleData.currentPage());
               }
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc2_.name)
                  {
                     case CopySummaryComp.BTN_ICON:
                        if((_loc2_.parent as CopySummaryComp).data.state == 2)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":(_loc2_.parent as CopySummaryComp).data.tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if((_loc2_.parent as CopySummaryComp).data.state == 3)
                        {
                           ModuleData.backPage = this.comp.pageNav.currentPage;
                           openModule(ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE,true,[(_loc2_.parent as CopySummaryComp).data,ModuleData.purchasedChallengeTimes,ModuleData.canBuyChallengeTimes,ModuleData.challengeRemainderTimes,ModuleData.exerciseRemainderTimes]);
                        }
                  }
            }
         }
      }
      
      private function _pageChange(param1:PageNavigatorEvent) : void
      {
         this.comp.currentPageList(ModuleData.abyssCopys,param1.currentPage);
      }
      
      public function get comp() : TeamChallengeChooseCopyComp
      {
         return viewComponent as TeamChallengeChooseCopyComp;
      }
   }
}

