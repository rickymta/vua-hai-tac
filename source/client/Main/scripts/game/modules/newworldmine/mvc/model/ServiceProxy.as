package game.modules.newworldmine.mvc.model
{
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "game.modules.newworldmine.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_NPC_ATTACK_NOW,this._reNpcAttackNow);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_INFO,this._reMinesInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_ATTACK,this._reAttack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_GIVEN_UP,this._reGivenUp);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_PLUNDER,this._rePlunder);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_NEW_WORLD_MINE_INFO,this._mineInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_NEW_WORLD_MINE_NPC_ATTACK,this._npcAttack);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_NEW_WORLD_MINE_REPORT,this._report);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_NEW_WORLD_MINE_NPC_ATTACK_NOW,this._reNpcAttackNow);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_NEW_WORLD_MINE_INFO,this._reMinesInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_NEW_WORLD_MINE_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_NEW_WORLD_MINE_ATTACK,this._reAttack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_NEW_WORLD_MINE_GIVEN_UP,this._reGivenUp);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_NEW_WORLD_MINE_PLUNDER,this._rePlunder);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_NEW_WORLD_MINE_INFO,this._mineInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_NEW_WORLD_MINE_NPC_ATTACK,this._npcAttack);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_NEW_WORLD_MINE_REPORT,this._report);
      }
      
      public function initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NEW_WORLD_MINE_ENTER,new SocketCallback(NetConst.RE_NEW_WORLD_MINE_ENTER));
      }
      
      public function minesInfo(param1:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NEW_WORLD_MINE_INFO,new SocketCallback(NetConst.RE_NEW_WORLD_MINE_INFO,[param1]),this._dataProxy.dataVO.nowInPageNum);
      }
      
      private function _reMinesInfo(param1:SocketDataEvent) : void
      {
         this._dataProxy.minesInfo(param1.data as Array,param1.callbackParames[0]);
         sendNotification(NoticeConst.NEW_WORLD_MINE_INOF);
      }
      
      private function _reEnter(param1:SocketDataEvent) : void
      {
         this._dataProxy.initData(param1.data);
         this.minesInfo(true);
      }
      
      public function attack() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NEW_WORLD_MINE_ATTACK,new SocketCallback(NetConst.RE_NEW_WORLD_MINE_ATTACK),this._dataProxy.dataVO.nowViewMineInPageNum,this._dataProxy.dataVO.nowViewMineID);
      }
      
      private function _reAttack(param1:SocketDataEvent) : void
      {
         var _loc2_:BattleModuleParams = null;
         if(param1.data.ret_code == 10000)
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1.data.fight_ret;
            sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
            param1.data.resource_id = this._dataProxy.dataVO.nowViewMineID;
            param1.data.page_id = this._dataProxy.dataVO.nowViewMineInPageNum;
            this._dataProxy.myMine(param1.data);
            if(this._dataProxy.dataVO.myOccupationTimesRemaining > -1)
            {
               --this._dataProxy.dataVO.myOccupationTimesRemaining;
               sendNotification(NoticeConst.NEW_WORLD_MINE_OCCUPATION_TIMES_REMAINING,this._dataProxy.dataVO.myOccupationTimesRemaining);
            }
         }
      }
      
      public function plunder() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NEW_WORLD_MINE_PLUNDER,new SocketCallback(NetConst.RE_NEW_WORLD_MINE_PLUNDER),this._dataProxy.dataVO.nowViewMineInPageNum,this._dataProxy.dataVO.nowViewMineID);
      }
      
      private function _rePlunder(param1:SocketDataEvent) : void
      {
         var _loc2_:BattleModuleParams = null;
         if(param1.data.success)
         {
            _loc2_ = new BattleModuleParams();
            _loc2_.battleString = param1.data.client;
            sendNotification(NoticeConst.ENTER_BATTLE,_loc2_);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + Number(param1.data.belly);
            if(this._dataProxy.dataVO.myPlunderTimesRemaining > -1)
            {
               --this._dataProxy.dataVO.myPlunderTimesRemaining;
               sendNotification(NoticeConst.NEW_WORLD_MINE_PLUNDER_TIMES_REMAINING,this._dataProxy.dataVO.myPlunderTimesRemaining);
            }
         }
         else
         {
            this._dataProxy.setMyPlunderFailCD(param1.data.plunder_cool_time * 1000);
         }
      }
      
      public function givenUp() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NEW_WORLD_MINE_GIVEN_UP,new SocketCallback(NetConst.RE_NEW_WORLD_MINE_GIVEN_UP),this._dataProxy.dataVO.myMineInPageNum,this._dataProxy.dataVO.myMineID);
      }
      
      private function _reGivenUp(param1:SocketDataEvent) : void
      {
         if(param1.data.success)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + Number(param1.data.belly);
            this._dataProxy.dataVO.nextNPCAttackCD[1] = 0;
            this._dataProxy.resetMyMine();
            sendNotification(NoticeConst.NEW_WORLD_MINE_GIVEN_UP);
         }
      }
      
      public function npcAttackNow() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_NEW_WORLD_MINE_NPC_ATTACK_NOW,new SocketCallback(NetConst.RE_NEW_WORLD_MINE_NPC_ATTACK_NOW),this._dataProxy.dataVO.myMineInPageNum,this._dataProxy.dataVO.myMineID);
      }
      
      private function _reNpcAttackNow(param1:SocketDataEvent) : void
      {
         if(this._dataProxy.dataVO.npcAttackNowSpendType == 0)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - Number(param1.data.cost);
         }
         else if(this._dataProxy.dataVO.npcAttackNowSpendType == 1)
         {
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - Number(param1.data.cost);
         }
         this._dataProxy.setNpcAttackNowCD(param1.data.manual_cd * 1000);
      }
      
      private function _mineInfo(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.NEW_WORLD_MINE_INOF,this._dataProxy.mineInfo(param1.data));
      }
      
      private function _npcAttack(param1:SocketDataEvent) : void
      {
         this._dataProxy.setNPCAttack(param1.data.attackTime * 1000,param1.data.pirate_id,param1.data.npc_count++);
      }
      
      private function _report(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.NEW_WORLD_MINE_REPORT,this._dataProxy.report(param1.data));
      }
   }
}

