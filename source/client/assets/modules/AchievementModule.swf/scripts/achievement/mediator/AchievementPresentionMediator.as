package achievement.mediator
{
   import achievement.commands.CmdGetKeepOnlineAchievements;
   import achievement.commands.CmdGetLastOnlineAchievements;
   import achievement.proxy.AchievementPresentionProxy;
   import achievement.ui.AchievementPresentationPart;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.UrlManager;
   import game.mvc.NoticeConst;
   import game.xmlParsers.achievement.Achievement;
   import game.xmlParsers.achievement.AchievementManager;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchievementPresentionMediator extends PirateMediator
   {
      
      private static const NAME:String = "AchievementPresentionMediator";
      
      private var _vc:AchievementPresentationPart;
      
      public function AchievementPresentionMediator(param1:AchievementPresentationPart)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.showHandle = this.onVCShow;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new AchievementPresentionProxy());
         facade.registerCommand(NoticeConst.CS_GET_KEEP_ONLINE_ACHIEVEMENTS,CmdGetKeepOnlineAchievements);
         facade.registerCommand(NoticeConst.CS_GET_LAST_ONLINE_ACHIEVEMENTS,CmdGetLastOnlineAchievements);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.ACHIEVEMENT_GET,NoticeConst.SC_GET_KEEP_ONLINE_ACHIEVEMENTS,NoticeConst.SC_GET_LAST_ONLINE_ACHIEVEMENTS,NoticeConst.STAGE_RESIZE];
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      public function onVCShow(param1:Object) : void
      {
         var data:Object = param1;
         this.checkDataAvialable(function():void
         {
            facade.sendNotification(NoticeConst.CS_GET_KEEP_ONLINE_ACHIEVEMENTS);
            facade.sendNotification(NoticeConst.CS_GET_LAST_ONLINE_ACHIEVEMENTS);
         });
      }
      
      private function playCartoon(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:Achievement = AchievementManager.getAchievement(param1);
         _loc3_ = _loc2_.des;
         if(_loc2_.des.length >= 14)
         {
            _loc3_ = _loc2_.des.substr(0,14) + "...";
         }
         this._vc.playPresent(_loc2_.name,UrlManager.getAchievementImgUrl(_loc2_.icoUrl),_loc2_.score,_loc3_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:AchievementPresentionProxy = facade.retrieveProxy(AchievementPresentionProxy.NAME) as AchievementPresentionProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.ACHIEVEMENT_GET:
               this.playCartoon(param1.getBody().toString());
               break;
            case NoticeConst.SC_GET_KEEP_ONLINE_ACHIEVEMENTS:
               if(_loc3_ is Array)
               {
                  facade.sendNotification(NoticeConst.CS_GET_KEEP_ONLINE_ACHIEVEMENTS);
               }
               else if(_loc3_ == 0)
               {
                  this._vc.stopRtKeep();
               }
               else
               {
                  this._vc.resetRtKeep((_loc3_ + 1) * 1000);
               }
               break;
            case NoticeConst.SC_GET_LAST_ONLINE_ACHIEVEMENTS:
               if(_loc3_ is Array)
               {
                  facade.sendNotification(NoticeConst.CS_GET_LAST_ONLINE_ACHIEVEMENTS);
               }
               else if(_loc3_ == 0)
               {
                  this._vc.stopRtLast();
               }
               else
               {
                  this._vc.resetRtLast((_loc3_ + 1) * 1000);
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this._vc.x = 630 - (Core.baseStgW - Core.stgW) / 2;
               this._vc.y = 650 - (Core.baseStgH - Core.stgH);
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
   }
}

