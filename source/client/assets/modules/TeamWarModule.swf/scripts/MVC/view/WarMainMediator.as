package MVC.view
{
   import MVC.model.TeamWarDataProxy;
   import game.modules.battle.BattleConst;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import manager.ConfigerManagerOfTW;
   import manager.SourceManagerOfTW;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.DisplayHelper;
   
   public final class WarMainMediator extends Mediator
   {
      
      public static const NAME:String = "TeamWarMainMediator";
      
      public var WarEndCallBack:Function;
      
      public function WarMainMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NOTIFACATION_NAMES.WAR_END_PRELOAD,NOTIFACATION_NAMES.TEAM_WAR_ANIMATION_END,NOTIFACATION_NAMES.JUMP_TEAM_WAR_ANIMATION,NOTIFACATION_NAMES.TEAM_WAR_REQUEST_END,NOTIFACATION_NAMES.WAR_ERROR_PRELOAD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var dataProxy:TeamWarDataProxy = null;
         var viewMediator:WarMediator = null;
         var musicid:uint = 0;
         var proxy:WarMediator = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NOTIFACATION_NAMES.WAR_ERROR_PRELOAD:
               PopUpCenter.alertWin("加载资源失败,点击确定退出",null,function clickOk():void
               {
                  AppFacade.instance.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_REQUEST_END);
               },true);
               break;
            case NOTIFACATION_NAMES.WAR_END_PRELOAD:
               AppFacade.instance.removeMediator(WarPreLoadMediator.NAME);
               if(ConfigerManagerOfTW.mode == ConfigerManagerOfTW.MODE_DEBUG)
               {
                  UISprite.initial(SourceManagerOfTW.instance.textlayer);
               }
               if(!AppFacade.instance.hasMediator(WarMediator.NAME))
               {
                  AppFacade.instance.registerMediator(new WarMediator());
               }
               if(!AppFacade.instance.hasMediator(WarOverMediator.NAME))
               {
                  AppFacade.instance.registerMediator(new WarOverMediator());
               }
               if(Boolean(SourceManagerOfTW.instance.backGroundLayer) && Boolean(SourceManagerOfTW.instance.backGround))
               {
                  SourceManagerOfTW.instance.backGroundLayer.addChild(SourceManagerOfTW.instance.backGround);
               }
               DisplayHelper.removeFromStage(BattleConst.mask);
               this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_START);
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_END);
               break;
            case NOTIFACATION_NAMES.TEAM_WAR_REQUEST_END:
               dataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               if(dataProxy)
               {
                  musicid = dataProxy.battleList.musicid;
                  AppFacade.instance.sendNotification(NoticeConst.STOP_BGM,musicid);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.STOP_BGM);
               }
               viewMediator = AppFacade.instance.retrieveMediator(WarMediator.NAME) as WarMediator;
               if(viewMediator)
               {
                  viewMediator.stopWar();
                  viewMediator.dispose();
               }
               this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_REMOVE_OVER_UI);
               AppFacade.instance.removeProxy(TeamWarDataProxy.NAME);
               AppFacade.instance.removeCommand(NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA);
               AppFacade.instance.removeCommand(NOTIFACATION_NAMES.GET_WAR_BATTLE_LIST);
               AppFacade.instance.removeCommand(NOTIFACATION_NAMES.TEAM_WAR_SHOW_WORDS);
               AppFacade.instance.removeMediator(WarPreLoadMediator.NAME);
               AppFacade.instance.removeMediator(WarMediator.NAME);
               AppFacade.instance.removeMediator(WarInfoMediator.NAME);
               AppFacade.instance.removeMediator(WarOverMediator.NAME);
               SourceManagerOfTW.instance.dispose();
               if(this.WarEndCallBack != null)
               {
                  this.WarEndCallBack();
                  this.WarEndCallBack = null;
               }
               break;
            case NOTIFACATION_NAMES.JUMP_TEAM_WAR_ANIMATION:
            case NOTIFACATION_NAMES.TEAM_WAR_ANIMATION_END:
               proxy = AppFacade.instance.retrieveMediator(WarMediator.NAME) as WarMediator;
               proxy.stopWar();
               this.sendNotification(NOTIFACATION_NAMES.TEAM_WAR_SHOW_OVER_UI);
         }
      }
   }
}

