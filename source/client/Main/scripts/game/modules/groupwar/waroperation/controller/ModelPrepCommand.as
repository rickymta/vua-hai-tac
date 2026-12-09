package game.modules.groupwar.waroperation.controller
{
   import game.modules.groupwar.waroperation.model.DataProxy;
   import game.modules.groupwar.waroperation.model.ServiceProxy;
   import game.modules.groupwar.waroperation.model.vo.NoteVO;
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
         _loc2_.textureNameVO = param1.getBody()[1];
         if(param1.getBody()[2] == null)
         {
            _loc2_.noteVO = new NoteVO();
            _loc2_.noteVO.refresh = NetConst.SC_GROUP_WAR_REFRESH;
            _loc2_.noteVO.fightResult = NetConst.SC_GROUP_WAR_FIGHT_RESULT;
            _loc2_.noteVO.join = NetConst.CS_GROUP_WAR_JOIN;
            _loc2_.noteVO.reJoin = NetConst.RE_GROUP_WAR_JOIN;
         }
         else
         {
            _loc2_.noteVO = param1.getBody()[2];
         }
         facade.registerProxy(new ServiceProxy());
      }
   }
}

