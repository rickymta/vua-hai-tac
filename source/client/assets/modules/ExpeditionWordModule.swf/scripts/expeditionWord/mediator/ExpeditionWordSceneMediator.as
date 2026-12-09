package expeditionWord.mediator
{
   import expeditionWord.command.ExpeditionWordCommand;
   import expeditionWord.proxy.ExpeditionWordProxy;
   import expeditionWord.view.ExpeditionWordScene;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ExpeditionWordSceneMediator extends PirateMediator
   {
      
      public static const NAME:String = "expeditionWordSceneMediator";
      
      public function ExpeditionWordSceneMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STRONG_WORLD_BATTLE_GETREWARD,NoticeConst.STRONG_WORLD_BATTLE_FIGHTAGAIN,NoticeConst.SC_WORLD_BATTLE_GETREWARD,NoticeConst.SC_STRONG_WORLD_RETURN,NoticeConst.SC_STRONG_WORLD_ADDBUFF,NoticeConst.SC_STRENGTH_WORLD_REFRESHLIST];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.STRONG_WORLD_BATTLE_GETREWARD:
               sendNotification(NoticeConst.CS_WORLD_BATTLE_GETREWARD);
               break;
            case NoticeConst.STRONG_WORLD_BATTLE_FIGHTAGAIN:
               _loc2_ = this.comp().sceneMiddle.curId;
               AppFacade.instance.sendNotification(NoticeConst.CS_FORMATMONSTERINFO,{
                  "id":_loc2_,
                  "tpye":1
               });
               break;
            case NoticeConst.SC_WORLD_BATTLE_GETREWARD:
               _loc3_ = param1.getBody();
               this.comp().setViewData(_loc3_);
               break;
            case NoticeConst.SC_STRONG_WORLD_RETURN:
               _loc3_ = param1.getBody();
               if(_loc3_)
               {
                  this.comp().passEffect.visible = false;
                  this.comp().passEffect.stop();
                  this.comp().sceneMiddle.initListMc(_loc3_.passnum,_loc3_.buyboxnum);
               }
               else
               {
                  this.comp().passEffect.visible = true;
                  this.comp().passEffect.play();
                  this.comp().sceneMiddle.initListMc(29,1);
               }
               break;
            case NoticeConst.SC_STRONG_WORLD_ADDBUFF:
               _loc3_ = param1.getBody();
               this.comp().updateBuff(_loc3_);
               break;
            case NoticeConst.SC_STRENGTH_WORLD_REFRESHLIST:
               _loc3_ = param1.getBody();
               this.comp().rankList.showView(_loc3_);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ExpeditionWordProxy());
         facade.registerCommand(NoticeConst.CS_JOINGOLDEXPEDITION,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_WORLD_BATTLE_GETREWARD,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_GOLD_BUYBOX,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_ISHASBUFF,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_ADDBUFF,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_UPDATEBUFF,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_RETURN,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_FORMATMONSTERINFO,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRENGTH_WORLD_REFRESHLIST,ExpeditionWordCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_GOLD_BUYTIMESBOX,ExpeditionWordCommand);
      }
      
      override public function onRemove() : void
      {
      }
      
      private function comp() : ExpeditionWordScene
      {
         return this.viewComponent as ExpeditionWordScene;
      }
   }
}

