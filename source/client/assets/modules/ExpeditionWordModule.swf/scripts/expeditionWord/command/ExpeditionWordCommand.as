package expeditionWord.command
{
   import expeditionWord.proxy.ExpeditionWordProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ExpeditionWordCommand extends SimpleCommand
   {
      
      public function ExpeditionWordCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ExpeditionWordProxy = facade.retrieveProxy(ExpeditionWordProxy.NAME) as ExpeditionWordProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_FORMATMONSTERINFO:
               if(_loc3_.hasOwnProperty("tpye"))
               {
                  _loc2_.getMonsterInfo(_loc3_.id,_loc3_.tpye);
               }
               else
               {
                  _loc2_.getMonsterInfo(_loc3_,0);
               }
               break;
            case NoticeConst.CS_CHANGFORMATHEROS:
               _loc2_.changeFormatHeros(_loc3_);
               break;
            case NoticeConst.CS_STARTPKWORLDTION:
               _loc2_.startPk(_loc3_);
               break;
            case NoticeConst.CS_JOINGOLDEXPEDITION:
               _loc2_.jionGold();
               break;
            case NoticeConst.CS_WORLD_BATTLE_GETREWARD:
               _loc2_.getStar();
               break;
            case NoticeConst.CS_STRONG_WORLD_GOLD_BUYBOX:
               _loc2_.buyBox(_loc3_);
               break;
            case NoticeConst.CS_STRONG_WORLD_ISHASBUFF:
               _loc2_.ishasBuff();
               break;
            case NoticeConst.CS_STRONG_WORLD_ADDBUFF:
               _loc2_.addBuff(_loc3_);
               break;
            case NoticeConst.CS_STRONG_WORLD_UPDATEBUFF:
               _loc2_.updateBuff(_loc3_);
               break;
            case NoticeConst.CS_STRONG_WORLD_RETURN:
               _loc2_.tuichu();
               break;
            case NoticeConst.CS_STRENGTH_WORLD_REFRESHLIST:
               _loc2_.reFreshList();
               break;
            case NoticeConst.CS_STRONG_WORLD_GOLD_BUYTIMESBOX:
               _loc2_.buyTimesBox(_loc3_);
         }
      }
   }
}

