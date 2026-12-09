package game.modules.seeObjectInfo.command
{
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GetOtherGuildInfoCommand extends SimpleCommand
   {
      
      public const RE_GETUINION_INFO:String = "re.guild.getGuildInfoById";
      
      public function GetOtherGuildInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         BabelTimeSocket.getInstance().regCallback(this.RE_GETUINION_INFO,this.getOtherGuildHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_UNION_INFO_BYID,new SocketCallback(this.RE_GETUINION_INFO,[_loc2_]),_loc2_);
      }
      
      private function getOtherGuildHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:ModuleParams = null;
         BabelTimeSocket.getInstance().removeCallback(this.RE_GETUINION_INFO,this.getOtherGuildHandler);
         if(param1.error == "ok")
         {
            _loc2_ = new ModuleParams(ModuleName.module_SeeGuildInfo,ModuleParams.act_Open,param1.data);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
   }
}

