package piratebattlefieldmodule.mvc.model
{
   import game.core.scene.GameScene;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.VectorUtilities;
   import util.time.TimeManager;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "piratebattlefieldmodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GROUP_WAR_GET_ENTER_INFO,this._reEntered);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GROUP_WAR_GET_ENTER_INFO,this._reEntered);
      }
      
      public function entered(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_WAR_GET_ENTER_INFO,new SocketCallback(NetConst.RE_GROUP_WAR_GET_ENTER_INFO,[param1]),param1);
      }
      
      private function _reEntered(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data.res;
         _loc2_.battleID = param1.callbackParames[0];
         sendNotification(NoticeConst.GROUP_WAR_USER,_loc2_.user);
         var _loc3_:XML = XmlManager.pirateBattle.group_battle[0];
         var _loc4_:Array = this._winStreakConfig();
         var _loc5_:Vector.<Vector.<String>> = this._rankRewardConfig();
         sendNotification(NoticeConst.GROUP_WAR_INFO,{
            "gameSceneID":GameScene.PIRATE_BATTLE_FIELD_MODULE,
            "confirmNode":CloseNoticeFuncNode.NODE_PIRATE_BATTLE_FIELD,
            "attackerGroupID":_loc2_.attacker.groupId,
            "attackerResource":_loc2_.attacker.resource,
            "defenderGroupID":_loc2_.defender.groupId,
            "defenderResource":_loc2_.defender.resource,
            "endTime":TimeManager.setTimezoneOffset(_loc2_.field.endTime).time,
            "battleID":_loc2_.battleID,
            "removeJoinCd":_loc2_.user.extra.info.removeJoinCd,
            "autoNeedVip":int(_loc3_.@autoVip),
            "autoType":int(_loc3_.@autoType),
            "aotuCDTime":int(_loc3_.@autoTime) * 1000,
            "joinCDTime":int(_loc3_.@joinCDTime) * 1000,
            "joinCDGold":int(_loc3_.@joinCDGold),
            "joinCDGoldIncrease":int(_loc3_.@joinCDGoldIncrease),
            "encourageNeedEexperience":int(_loc3_.@encourageNeedEexperience),
            "encourageNeedGold":int(_loc3_.@encourageNeedGold),
            "duration":int(_loc3_.@duration) * 1000,
            "readyTime":int(_loc3_.@readyTime) * 1000,
            "restTime":int(_loc3_.@restTime) * 1000,
            "encourageCDTime":int(_loc3_.@encourageCD) * 1000,
            "levelLimit":int(_loc3_.@levelLimit),
            "maxResource":int(_loc3_.@initialResource) * 2,
            "winStreak":_loc4_[0],
            "reportMax":100,
            "winBelly":int(_loc3_.@winBelly),
            "winHonor":int(_loc3_.@winHonor),
            "resourceRewardMax":int(_loc3_.@resourceRewardLimit),
            "resourceRewardMin":int(_loc3_.@resourceRewardLower),
            "rankRewardConfig":_loc5_
         });
         var _loc6_:Object = _loc2_.field;
         _loc6_.winStreakNameColorTransform = _loc4_[1];
         _loc6_.battleID = _loc2_.battleID;
         _loc6_.refreshMs = _loc2_.refreshMs;
         _loc6_.speed = int(_loc3_.@speed);
         sendNotification(NoticeConst.GROUP_WAR_OPERATION_ROLE_REFRESH,_loc6_);
      }
      
      private function _rankRewardConfig() : Vector.<Vector.<String>>
      {
         var _loc4_:XML = null;
         var _loc1_:XMLList = XmlManager.group_battle_ranking.group_battle_ranking;
         var _loc2_:int = _loc1_.length();
         var _loc3_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc2_,true);
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc5_];
            _loc3_[_loc5_] = VectorUtilities.getFixedString([String(_loc4_.@rank),String(_loc4_.@belly),String(_loc4_.@experience),String(_loc4_.@gold),String(_loc4_.@prestige),String(_loc4_.@execution),String(_loc4_.@items),String(_loc4_.@honour)]);
            _loc5_++;
         }
         return _loc3_;
      }
      
      private function _winStreakConfig() : Array
      {
         var _loc4_:XML = null;
         var _loc1_:XMLList = XmlManager.win_streak.win_streak;
         var _loc2_:int = _loc1_.length();
         var _loc3_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc2_,true);
         var _loc5_:Vector.<int> = new Vector.<int>();
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc6_];
            _loc3_[_loc6_] = VectorUtilities.getFixedString([String(_loc4_.@killNum),String(_loc4_.@winStreak),String(_loc4_.@winStreakEnd),String(_loc4_.@color)]);
            _loc5_[_loc6_] = int(_loc4_.@killNum);
            _loc6_++;
         }
         if(_loc5_.length > 3)
         {
            _loc5_.splice(2,1);
         }
         _loc5_.fixed = true;
         return [_loc3_,_loc5_];
      }
   }
}

