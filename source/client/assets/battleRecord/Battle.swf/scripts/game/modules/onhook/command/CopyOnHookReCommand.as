package game.modules.onhook.command
{
   import game.Environment;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.CommonProxy;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.modules.allblue.AllBlueBreedFishProxy;
   import game.modules.mainUI.proxy.CompensateProxy;
   import game.modules.npcTreasureBoat.NpcTreasureProxy;
   import game.modules.onhook.proxy.CopyOnHookProxy;
   import game.modules.onhook.proxy.PracticeProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.time.TimeManager;
   
   public class CopyOnHookReCommand extends SimpleCommand
   {
      
      private var _proxy:CopyOnHookProxy;
      
      public function CopyOnHookReCommand()
      {
         super();
         this._proxy = facade.retrieveProxy(CopyOnHookProxy.NAME) as CopyOnHookProxy;
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:NpcTreasureProxy = null;
         var _loc5_:AllBlueBreedFishProxy = null;
         var _loc6_:ActivityGuildProxy = null;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step15))
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_OFF_LINE_HOOKON,this.reLogin);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OFF_LINE_HOOKON,new SocketCallback(NetConst.RE_OFF_LINE_HOOKON));
         }
         (facade.retrieveProxy(CompensateProxy.NAME) as CompensateProxy).onInit();
         if(Environment.loadingParams.mergeServerTime)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_MERGESERVER_IS_COMPENSATION,this._showMergeServerRedress);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MERGESERVER_IS_COMPENSATION,new SocketCallback(NetConst.RE_MERGESERVER_IS_COMPENSATION));
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step27))
         {
            _loc4_ = facade.retrieveProxy(NpcTreasureProxy.NAME) as NpcTreasureProxy;
            _loc4_.getNpcNotice();
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
         {
            if(!facade.hasProxy(AllBlueBreedFishProxy.NAME))
            {
               facade.registerProxy(new AllBlueBreedFishProxy());
            }
            _loc5_ = facade.retrieveProxy(AllBlueBreedFishProxy.NAME) as AllBlueBreedFishProxy;
            _loc5_.getMyFishInfo();
         }
         if(!facade.hasProxy(PracticeProxy.NAME))
         {
            facade.registerProxy(new PracticeProxy());
         }
         var _loc2_:PracticeProxy = facade.retrieveProxy(PracticeProxy.NAME) as PracticeProxy;
         _loc2_.setPracticeTimer();
         var _loc3_:CommonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         _loc3_.getUserConfig();
         if(MainData.getInstance().userData.guild_id != 0)
         {
            if(!facade.hasProxy(ActivityGuildProxy.NAME))
            {
               facade.registerProxy(new ActivityGuildProxy());
            }
            _loc6_ = facade.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
            _loc6_.getMyGuildInfo();
         }
      }
      
      private function _showMergeServerRedress(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MERGESERVER_IS_COMPENSATION,this._showMergeServerRedress);
         if(int(param1.data) == 0)
         {
            sendNotification(NoticeConst.MERGE_SERVER_SHOW_REDRESS,true);
         }
      }
      
      private function reLogin(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:Array = null;
         var _loc7_:Date = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OFF_LINE_HOOKON,this.reLogin);
         _loc2_ = param1.data;
         var _loc3_:int = 0;
         var _loc4_:Boolean = true;
         if(_loc2_ != "ok")
         {
            for(_loc5_ in _loc2_)
            {
               if(_loc5_ == "last_atk_time" || _loc5_ == "start_time")
               {
                  _loc7_ = TimeManager.setTimezoneOffset(_loc2_[_loc5_] * 1000);
                  _loc2_[_loc5_] = _loc7_.time / 1000;
               }
            }
            this._proxy.startTime = _loc2_.start_time;
            this._proxy.selArmyId = _loc2_.army_id;
            this._proxy.updateAttackInfo(_loc2_,0);
            _loc3_ = int(_loc2_.times);
            if(_loc2_.annihilate < _loc3_)
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON_ATTACK,0,[_loc2_.army_id,_loc3_,_loc4_,_loc2_.copy_id,0],true));
            }
            else
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.COPY_HOOKON_OVER,0,[0,0],true));
            }
            _loc6_ = this._proxy.selArmyRewardInfo;
         }
      }
   }
}

