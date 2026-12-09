package groupswitchmodule.mvc.model
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import groupswitchmodule.mvc.view.utils.GL;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.RetState;
   import util.VectorUtilities;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "groupswitchmodule.mvc.model.ServiceProxy";
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GROUP_TRANSFER_BY_GOLD,this._reGroupSwitch);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GROUP_TRANSFER_BY_ITEM,this._reGroupSwitch);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GROUP_TRANSFER_BY_GOLD,this._reGroupSwitch);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GROUP_TRANSFER_BY_ITEM,this._reGroupSwitch);
      }
      
      private function _reGroupSwitch(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         var _loc8_:String = null;
         var _loc3_:int = int(param1.callbackParames[0]);
         var _loc4_:int = int(param1.callbackParames[1]);
         if(param1.data is String)
         {
            _loc8_ = String(param1.data);
         }
         else
         {
            _loc8_ = String(param1.data.ret);
         }
         if(_loc8_ == RetState.OK)
         {
            switch(_loc3_)
            {
               case 0:
                  MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this._dataProxy.needGold();
                  ++MainData.getInstance().userData.groupSwitchGold;
                  break;
               case 1:
                  _loc5_ = param1.data.grid;
                  for(_loc6_ in _loc5_)
                  {
                     _loc7_ = ItemFactory.creatItem(_loc5_[_loc6_]);
                     MainData.getInstance().bagData.getBagByGridIndex(_loc6_).addGrid(_loc6_,_loc7_);
                  }
                  --this._dataProxy.dataVO.dataGoodNum;
                  break;
               case 2:
                  ++MainData.getInstance().userData.groupSwitchFree;
            }
            MainData.getInstance().userData.group_id = _loc4_;
            sendNotification(NoticeConst.GROUP_SWITCH_OK);
         }
         else if(_loc8_ == RetState.BOSS)
         {
            _loc2_ = Globalization.getString(GL.NO_BOSS);
         }
         else if(_loc8_ == RetState.OLYMPIC)
         {
            _loc2_ = Globalization.getString(GL.NO_ARENA);
         }
         if(_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function groupSwitch() : void
      {
         var _loc1_:int = this._dataProxy.dataVO.dataSelectGroup + 1;
         switch(this._dataProxy.dataVO.dataSelectRadio)
         {
            case 0:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_TRANSFER_BY_GOLD,new SocketCallback(NetConst.RE_GROUP_TRANSFER_BY_GOLD,[this._dataProxy.dataVO.dataSelectRadio,_loc1_]),_loc1_,this._dataProxy.needGold());
               break;
            case 1:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_TRANSFER_BY_ITEM,new SocketCallback(NetConst.RE_GROUP_TRANSFER_BY_ITEM,[this._dataProxy.dataVO.dataSelectRadio,_loc1_]),_loc1_);
               break;
            case 2:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_TRANSFER_BY_GOLD,new SocketCallback(NetConst.RE_GROUP_TRANSFER_BY_GOLD,[this._dataProxy.dataVO.dataSelectRadio,_loc1_]),_loc1_,0);
         }
      }
      
      public function getConfig() : void
      {
         var _loc5_:Vector.<String> = null;
         var _loc6_:XML = null;
         var _loc1_:XML = XmlManager.group_exchange.group_exchange[0];
         var _loc2_:XMLList = XmlManager.campXml.camp;
         var _loc3_:int = 3;
         var _loc4_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc3_,true);
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_)
         {
            _loc6_ = _loc2_[_loc7_];
            _loc5_ = VectorUtilities.getFixedString([String(_loc6_.@name),String(_loc6_.@desc),"bitmaps/group/" + (_loc7_ + 1) + ".png"]);
            _loc4_[_loc7_] = _loc5_;
            _loc7_++;
         }
         this._dataProxy.dataConfigReady(_loc1_,_loc4_);
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

