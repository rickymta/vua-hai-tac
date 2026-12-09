package ChallengeGuild.mediator
{
   import ChallengeGuild.command.ChallengeGuildGainsCommand;
   import ChallengeGuild.view.ChallengeGuildGainsReplayMassWin;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ChallengeGuildGainsReplayMassWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "ChallengeGuildGainsReplayMassWinMediator";
      
      public function ChallengeGuildGainsReplayMassWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_GET_GUILDSERVICEWAR_GETRECORD,{
            "replay":param1.replay,
            "type":1
         });
         this.getView().setRankData(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_GUILDSERVICEWAR_GETRECORD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_GUILDSERVICEWAR_GETRECORD:
               _loc2_ = [];
               _loc3_ = param1.getBody();
               _loc4_ = _loc3_.arena;
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_[_loc5_].length)
                  {
                     _loc2_.push(_loc4_[_loc5_][_loc6_]);
                     _loc6_++;
                  }
                  _loc5_++;
               }
               this.getView().setData(_loc2_,_loc3_);
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_GET_GUILDSERVICEWAR_GETRECORD,ChallengeGuildGainsCommand);
      }
      
      public function getView() : ChallengeGuildGainsReplayMassWin
      {
         return this.viewComponent as ChallengeGuildGainsReplayMassWin;
      }
   }
}

