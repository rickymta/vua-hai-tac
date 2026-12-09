package WorldRes.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.worldRes.WorldRes;
   import game.xmlParsers.worldRes.WorldResManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class WorldResProxy extends Proxy
   {
      
      public static const NAME:String = "WorldResProxy";
      
      private var _worldResModels:Array = null;
      
      public var isPresidentOrVice:Boolean = false;
      
      private var resIdToIndex:Object = new Object();
      
      public function WorldResProxy()
      {
         super(NAME);
         this._worldResModels = new Array();
      }
      
      public function get worldResModels() : Array
      {
         return this._worldResModels;
      }
      
      public function get worldResCount() : uint
      {
         return this._worldResModels.length;
      }
      
      public function setContent(param1:Object) : void
      {
         this.modifyWorldResInfos(param1.world_resources,Array(param1.signup_list));
      }
      
      private function modifyWorldResInfos(param1:Object, param2:Array) : void
      {
         var _loc8_:String = null;
         this.clearWorldResModels();
         var _loc3_:uint = 0;
         var _loc4_:WorldRes = null;
         var _loc5_:WorldResModel = null;
         var _loc6_:Array = WorldResManager.getAllWorldRes();
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc7_];
            _loc5_ = this._worldResModels[_loc7_];
            if(!_loc5_)
            {
               _loc5_ = new WorldResModel();
               this._worldResModels.push(_loc5_);
            }
            _loc5_.resId = _loc4_.id;
            _loc5_.icoUrl = _loc4_.iconId;
            _loc5_.resIncome = _loc4_.income;
            _loc5_.resLevel = _loc4_.level;
            _loc5_.resName = _loc4_.name;
            _loc5_.state = _loc5_.stateCache = this.hasSignup(param2[0],_loc5_.resId) ? Globalization.getString("WorldRes.13") : Globalization.getString("WorldRes.14");
            _loc5_.canAttackGuildLevel = _loc4_.canAttackGuildLevel;
            this.resIdToIndex[_loc5_.resId.toString()] = _loc7_;
            _loc7_++;
         }
         for(_loc8_ in param1)
         {
            _loc5_ = this._worldResModels[this.resIdToIndex[_loc8_]];
            _loc5_.guildLevel = param1[_loc8_].guild_level;
            _loc5_.guildId = param1[_loc8_].guild_id;
            _loc5_.guildName = param1[_loc8_].guild_name;
            _loc5_.guildEmblem = param1[_loc8_].guild_emblem;
         }
      }
      
      private function hasSignup(param1:Array, param2:int) : Boolean
      {
         var _loc3_:Object = null;
         for each(_loc3_ in param1)
         {
            if(_loc3_.resource_id == param2)
            {
               return true;
            }
         }
         return false;
      }
      
      private function clearWorldResModels() : void
      {
         var _loc1_:WorldResModel = null;
         if(this._worldResModels.length != 0)
         {
            for each(_loc1_ in this._worldResModels)
            {
               _loc1_.reset();
            }
         }
      }
      
      public function RegCbAndSendMsgCmdGetRoleType() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_GET_MEMBER_ROLETYPE,this.CallbackCmdGetRoleType);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_GET_MEMBER_ROLETYPE,new SocketCallback(NetConst.RE_GUILD_GET_MEMBER_ROLETYPE));
      }
      
      private function CallbackCmdGetRoleType(param1:SocketDataEvent) : void
      {
         this.isPresidentOrVice = param1.data.role_type != 0 && param1.data.length != 0;
         facade.sendNotification(NoticeConst.SC_GUILD_GET_MEMBER_ROLETYPE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_GET_MEMBER_ROLETYPE,this.CallbackCmdGetRoleType);
      }
      
      public function RegCbAndSendMsgCmdGetWorldResAllInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDWORLDRES_GET_ALL,this.CallbackCmdGetWorldResAllInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWORLDRES_GET_ALL,new SocketCallback(NetConst.RE_GUILDWORLDRES_GET_ALL));
      }
      
      private function CallbackCmdGetWorldResAllInfo(param1:SocketDataEvent) : void
      {
         this.setContent(param1.data);
         facade.sendNotification(NoticeConst.SC_GUILDWORLDRES_GET_ALL);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDWORLDRES_GET_ALL,this.CallbackCmdGetWorldResAllInfo);
      }
      
      public function RegCbAndSendMsgCmdSignUp(param1:Object) : void
      {
         var _loc2_:Object = param1;
         var _loc3_:int = int(_loc2_);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDRES_SIGNUP,this.CallbackCmdSignUp);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDRES_SIGNUP,new SocketCallback(NetConst.RE_WORLDRES_SIGNUP,[_loc3_]),_loc2_);
      }
      
      private function CallbackCmdSignUp(param1:SocketDataEvent) : void
      {
         var _loc3_:WorldResModel = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.data.error_code == 10000)
         {
            for each(_loc3_ in this._worldResModels)
            {
               if(_loc3_.resId == _loc2_)
               {
                  _loc3_.state = _loc3_.stateCache = Globalization.getString("WorldRes.13");
               }
            }
         }
         facade.sendNotification(NoticeConst.SC_WORLDRES_SIGNUP,{
            "errorCode":param1.data.error_code,
            "resId":_loc2_
         });
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDRES_SIGNUP,this.CallbackCmdSignUp);
      }
   }
}

