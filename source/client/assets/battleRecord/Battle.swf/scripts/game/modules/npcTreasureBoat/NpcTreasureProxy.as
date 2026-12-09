package game.modules.npcTreasureBoat
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class NpcTreasureProxy extends Proxy
   {
      
      public static const NAME:String = "NpcTreasureProxy";
      
      public var isShowBlackNpcTip:Boolean;
      
      public function NpcTreasureProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_GETNPCRETURNBOAT,this.npcBackTipInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXITGUILDGETBRLLY,this.exitGuildGetBelly);
      }
      
      public function getNpcNotice() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HASTREASURENPC,this.npcTipInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HASTREASURENPC,new SocketCallback(NetConst.RE_HASTREASURENPC));
      }
      
      private function exitGuildGetBelly(param1:SocketDataEvent) : void
      {
         PopUpCenter.alertWin("推了");
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.data.belly;
      }
      
      private function npcBackTipInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc3_:int = XmlManager.npctreasureXml.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = XmlManager.npctreasureXml.npctreasure[_loc4_].attribute("id");
            if(_loc5_ != "")
            {
               _loc6_ = XmlManager.npctreasureXml.npctreasure[_loc4_].attribute("boat_ids");
               _loc7_ = _loc6_.split(",");
               _loc2_ = int(_loc7_[0]);
            }
            _loc4_++;
         }
         if(param1.data.boatid != _loc2_)
         {
            if(param1.data.ret == "yes")
            {
               this.sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
            }
            else
            {
               this.sendNotification(NoticeConst.HIDE_TIP);
            }
         }
         else if(param1.data.ret == "yes")
         {
            this.sendNotification(NoticeConst.ADD_BLACK_TIP,{
               "key":"BlackBoatNpcTip",
               "x":630,
               "y":200
            });
            this.isShowBlackNpcTip = true;
         }
         else
         {
            this.sendNotification(NoticeConst.HIDE_BLACK_TIP);
            this.isShowBlackNpcTip = false;
         }
      }
      
      private function npcTipInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HASTREASURENPC,this.npcTipInfo);
         var _loc3_:int = XmlManager.npctreasureXml.children().length();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = XmlManager.npctreasureXml.npctreasure[_loc4_].attribute("id");
            if(_loc6_ != "")
            {
               _loc7_ = XmlManager.npctreasureXml.npctreasure[_loc4_].attribute("boat_ids");
               _loc8_ = _loc7_.split(",");
               _loc2_ = int(_loc8_[0]);
            }
            _loc4_++;
         }
         var _loc5_:Array = param1.data.boatids;
         if(_loc5_.indexOf(_loc2_) != -1)
         {
            this.sendNotification(NoticeConst.ADD_BLACK_TIP,{
               "key":"BlackBoatNpcTip",
               "x":630,
               "y":200
            });
            this.isShowBlackNpcTip = true;
         }
         if(param1.data.op == "yes")
         {
            if(_loc5_.length > 1)
            {
               if(_loc5_.indexOf(_loc2_) != -1)
               {
                  this.isShowBlackNpcTip = true;
                  this.sendNotification(NoticeConst.ADD_BLACK_TIP,{
                     "key":"BlackBoatNpcTip",
                     "x":630,
                     "y":200
                  });
                  this.sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
               }
               else
               {
                  this.sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
               }
            }
            else if(_loc5_.indexOf(_loc2_) != -1)
            {
               this.isShowBlackNpcTip = true;
               this.sendNotification(NoticeConst.ADD_BLACK_TIP,{
                  "key":"BlackBoatNpcTip",
                  "x":630,
                  "y":200
               });
            }
            else
            {
               this.sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
            }
         }
         else
         {
            this.sendNotification(NoticeConst.HIDE_TIP);
            this.sendNotification(NoticeConst.HIDE_BLACK_TIP);
            this.isShowBlackNpcTip = false;
         }
      }
   }
}

