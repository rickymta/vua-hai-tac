package game.modules.worldboss.command
{
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.worldboss.proxy.WorldBossProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class WorldBossCommand extends SimpleCommand
   {
      
      public function WorldBossCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:WorldBossProxy = AppFacade.instance.retrieveProxy(WorldBossProxy.NAME) as WorldBossProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_WORLDBOSS_HITBOSS:
               _loc2_.hitBoss();
               break;
            case NoticeConst.CS_BOSS_INSPIRE:
               this.inspireByExp();
               break;
            case NoticeConst.CS_BOSS_INSPIREBYGOLD:
               this.inspireByGold();
               break;
            case NoticeConst.CS_BOSS_REVIVE:
               _loc2_.revive();
               break;
            case NoticeConst.CS_BOSS_SUBCDTIME:
               _loc2_.subCdTime();
               break;
            case NoticeConst.CS_BOSS_LEAVEBOSS:
               if(GameScene.layer1SceneId == GameScene.WORLDBOSS)
               {
                  sendNotification(NoticeConst.ENTER_TOWN);
               }
               break;
            case NoticeConst.CS_BOSS_OVER:
               _loc2_.callbossOver();
               break;
            case NoticeConst.CS_BOSS_CANENTER:
               _loc2_.checkCanBoss(int(param1.getBody()));
               break;
            case NoticeConst.CS_BOSS_CANTERCHECK:
               _loc2_.canEnterCheckBoss(int(param1.getBody()));
               break;
            case NoticeConst.IS_USE_LINEUP:
               _loc2_.isUseFormation(int(_loc3_));
         }
      }
      
      private function inspireByExp() : void
      {
         if(!MainData.getInstance().groupData.available)
         {
            return;
         }
         var _loc1_:int = int(XmlManager.worldBossInspireConf.elements()[0].@inspireExp);
         if(MainData.getInstance().userData.experience_num < MainData.getInstance().groupData.roleModle.level * _loc1_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.116")});
            return;
         }
         var _loc2_:WorldBossProxy = AppFacade.instance.retrieveProxy(WorldBossProxy.NAME) as WorldBossProxy;
         _loc2_.inspire();
      }
      
      private function inspireByGold() : void
      {
         var _loc1_:int = int(XmlManager.worldBossInspireConf.elements()[0].@inspireGold);
         if(MainData.getInstance().userData.gold_num < _loc1_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.117")});
            return;
         }
         var _loc2_:WorldBossProxy = AppFacade.instance.retrieveProxy(WorldBossProxy.NAME) as WorldBossProxy;
         _loc2_.inspireByGold();
      }
   }
}

