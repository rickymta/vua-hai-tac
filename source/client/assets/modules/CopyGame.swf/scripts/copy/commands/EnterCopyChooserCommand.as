package copy.commands
{
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EnterCopyChooserCommand extends SimpleCommand
   {
      
      public function EnterCopyChooserCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETUSERLATESTCOPYINFO,this.onComplete);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETUSERLATESTCOPYINFO,new SocketCallback(NetConst.RE_COPY_GETUSERLATESTCOPYINFO));
      }
      
      private function onComplete(param1:SocketDataEvent) : void
      {
         var _loc3_:CopyInfo = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETUSERLATESTCOPYINFO,this.onComplete);
         var _loc2_:Object = param1.data;
         if(this.isNewPlayer(_loc2_))
         {
            _loc3_ = new CopyInfo(_loc2_);
            _loc4_ = int(_loc3_.copyID);
            MainData.getInstance().copyData.addCopy(_loc4_,_loc2_);
            sendNotification(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER,{
               "chooserID":_loc3_.copy.chooserID,
               "currentCopyID":_loc4_
            });
         }
         else
         {
            sendNotification(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER,{
               "chooserID":1,
               "currentCopyID":-1
            });
         }
      }
      
      private function isNewPlayer(param1:Object) : Boolean
      {
         return param1.copyInfo.hasOwnProperty("copy_id");
      }
   }
}

