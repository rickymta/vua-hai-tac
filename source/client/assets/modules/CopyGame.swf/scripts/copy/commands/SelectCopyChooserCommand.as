package copy.commands
{
   import copy.proxy.CopyChooserProxy;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyChooserManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SelectCopyChooserCommand extends SimpleCommand
   {
      
      private var _notifyData:Object;
      
      public function SelectCopyChooserCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._notifyData = param1.getBody();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_GETUSERLATESTCOPYINFO,this.onComplete);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_GETUSERLATESTCOPYINFO,new SocketCallback(NetConst.RE_COPY_GETUSERLATESTCOPYINFO));
      }
      
      private function onComplete(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_GETUSERLATESTCOPYINFO,this.onComplete);
         var _loc4_:CopyInfo = new CopyInfo(param1.data);
         if(param1.data.copyInfo.hasOwnProperty("copy_id"))
         {
            _loc7_ = int(_loc4_.copyID);
            if(MainData.getInstance().copyData.canEnterCopyIDs.indexOf(_loc7_) == -1)
            {
               MainData.getInstance().copyData.canEnterCopyIDs.push(_loc7_);
            }
            if(this._notifyData == null)
            {
               _loc2_ = int(_loc4_.copy.chooserID);
               _loc3_ = _loc7_;
            }
            else
            {
               _loc2_ = int(this._notifyData.chooserID);
               _loc3_ = int(this._notifyData.currentCopyID);
               this.proxy.autoEnter = this._notifyData.autoEnter;
            }
         }
         else
         {
            _loc2_ = 1;
            _loc3_ = -1;
         }
         switch(_loc3_)
         {
            case -1:
               this.proxy.emptyChooser = true;
               this.proxy.choosercurrentCopyID = CopyChooserManager.getCopiesByChooserID(_loc2_)[0];
               break;
            case 0:
               this.proxy.emptyChooser = false;
               this.proxy.choosercurrentCopyID = CopyChooserManager.getCopiesByChooserID(_loc2_)[0];
               break;
            default:
               this.proxy.emptyChooser = false;
               this.proxy.choosercurrentCopyID = _loc3_;
         }
         this.proxy.chooseId = _loc2_;
         this.proxy.chooseCopyIds = CopyChooserManager.getCopiesByChooserID(_loc2_);
         var _loc5_:Object = {};
         for each(_loc6_ in this.proxy.getCurrentCopyChooserProgress())
         {
            _loc5_[int(_loc6_)] = {"copy_id":int(_loc6_)};
         }
         this.proxy.setData(_loc5_);
         setTimeout(this.onGetCopyChooserInfo,100);
      }
      
      private function onGetCopyChooserInfo(param1:SocketDataEvent = null) : void
      {
         sendNotification(NoticeConst.SC_COPY_CHOOSER);
      }
      
      private function get proxy() : CopyChooserProxy
      {
         return facade.retrieveProxy(CopyChooserProxy.NAME) as CopyChooserProxy;
      }
   }
}

