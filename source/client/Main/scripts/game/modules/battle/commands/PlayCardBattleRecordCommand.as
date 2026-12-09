package game.modules.battle.commands
{
   import game.data.battle.BattleStringRequetDataOfCard;
   import game.modules.battle.proxy.BattleRecordPlayProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayCardBattleRecordCommand extends SimpleCommand
   {
      
      public function PlayCardBattleRecordCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BattleStringRequetDataOfCard = param1.getBody() as BattleStringRequetDataOfCard;
         var _loc3_:BattleRecordPlayProxy = facade.retrieveProxy(BattleRecordPlayProxy.NAME) as BattleRecordPlayProxy;
         if(_loc2_)
         {
            _loc3_.requestCardBattleString(_loc2_);
         }
      }
   }
}

