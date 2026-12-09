package game.modules.groupwar.warinfo.controller
{
   import game.modules.groupwar.warinfo.model.DataProxy;
   import game.modules.groupwar.warinfo.model.ServiceProxy;
   import game.modules.groupwar.warinfo.model.vo.NoteVO;
   import game.net.NetConst;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ModelPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ModelPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:DataProxy = new DataProxy();
         facade.registerProxy(_loc2_);
         _loc2_.infoVO.gameSceneID = param1.getBody()[1];
         if(param1.getBody()[2] == null)
         {
            _loc2_.noteVO = new NoteVO();
            _loc2_.noteVO.top = NetConst.SC_GROUP_WAR_BATTLE_TOP;
            _loc2_.noteVO.fightWin = NetConst.SC_GROUP_WAR_FIGHT_WIN;
            _loc2_.noteVO.fightLose = NetConst.SC_GROUP_WAR_FIGHT_LOSE;
            _loc2_.noteVO.touchDown = NetConst.SC_GROUP_WAR_TOUCH_DOWN;
            _loc2_.noteVO.battleEnd = NetConst.SC_GROUP_WAR_BATTLE_END;
            _loc2_.noteVO.reckon = NetConst.SC_GROUP_WAR_RECKON;
            _loc2_.noteVO.leave = NetConst.CS_GROUP_WAR_LEAVE;
            _loc2_.noteVO.reLeave = NetConst.RE_GROUP_WAR_LEAVE;
            _loc2_.noteVO.inspire = NetConst.CS_GROUP_WAR_INSPIRE;
            _loc2_.noteVO.reInspire = NetConst.RE_GROUP_WAR_INSPIRE;
            _loc2_.noteVO.removeJoinCD = NetConst.CS_GROUP_WAR_REMOVE_JOIN_CD;
            _loc2_.noteVO.reRemoveJoinCD = NetConst.RE_GROUP_WAR_REMOVE_JOIN_CD;
         }
         else
         {
            _loc2_.noteVO = param1.getBody()[2];
         }
         facade.registerProxy(new ServiceProxy());
      }
   }
}

