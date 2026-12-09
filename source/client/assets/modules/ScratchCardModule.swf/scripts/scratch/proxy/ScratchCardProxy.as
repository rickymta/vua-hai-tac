package scratch.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ScratchCardProxy extends Proxy
   {
      
      public static const NAME:String = "scratch.proxy.ScratchCardProxy";
      
      public function ScratchCardProxy()
      {
         super(NAME);
      }
      
      public function getScratchInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_SCRATCHCARD_INFO,this.getScratchHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SCRATCHCARD_INFO,new SocketCallback(NetConst.RE_GET_SCRATCHCARD_INFO));
      }
      
      private function getScratchHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_SCRATCHCARD_INFO,this.getScratchHandler);
         sendNotification(NoticeConst.SC_SCRATCH_GET_INFO,param1.data);
      }
      
      public function scratchCardInfo(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SCRATCH_CARD_HARD,this.reScratchCard);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SCRATCH_CARD_HARD,new SocketCallback(NetConst.RE_SCRATCH_CARD_HARD,[param1,param2,param3]),param1,param2);
      }
      
      private function reScratchCard(param1:SocketDataEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:String = null;
         var _loc8_:* = undefined;
         var _loc9_:int = 0;
         var _loc10_:Item = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:Item = null;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SCRATCH_CARD_HARD,this.reScratchCard);
         if(param1.data != null)
         {
            _loc6_ = param1.data.baginfo;
            _loc7_ = "";
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
            for(_loc8_ in _loc6_)
            {
               if(_loc6_[_loc8_].item_template_id)
               {
                  _loc9_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc6_[_loc8_].item_template_id));
                  _loc10_ = ItemFactory.creatItem(_loc6_[_loc8_]);
                  _loc11_ = _loc10_.item_num - _loc9_;
                  _loc12_ = _loc10_.name;
                  MainData.getInstance().bagData.setGridItem(_loc8_,_loc10_);
                  if(_loc6_[_loc8_].item_template_id != 120043)
                  {
                     _loc7_ += "\n" + _loc12_ + "*" + _loc11_;
                     if(_loc3_ == 1)
                     {
                        _loc5_ = int(_loc10_.itemTemplateID);
                     }
                  }
               }
               else
               {
                  _loc13_ = ItemFactory.creatItem(_loc6_[_loc8_]);
                  MainData.getInstance().bagData.setGridItem(_loc8_,_loc13_);
               }
            }
            sendNotification(NoticeConst.SC_TO_SCRATCH_CARD,{
               "data":param1.data,
               "curId":_loc5_,
               "kId":_loc2_,
               "cId":_loc3_,
               "leftNum":param1.data.num,
               "atxt":_loc7_
            });
         }
      }
   }
}

