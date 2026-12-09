package allBlue.mediator
{
   import allBlue.command.AllBlueCommand;
   import allBlue.dataManager.AllBlueManager;
   import allBlue.event.GatherEvent;
   import allBlue.proxy.MaterialProxy;
   import allBlue.util.AllBlueUtil;
   import allBlue.view.MaterialCollectWin;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class MaterialMediator extends PirateMediator
   {
      
      public static const NAME:String = "AllblueMaterialMediator";
      
      private var _materialWin:MaterialCollectWin;
      
      public function MaterialMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._materialWin = param1 as MaterialCollectWin;
         this._materialWin.addEventListener(GatherEvent.GATHER,this.collectHandler);
         this._materialWin.addEventListener(AllBlueUtil.ATTACK_New_MONSTER,this.attackNewMonster);
      }
      
      private function collectHandler(param1:GatherEvent) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:MaterialProxy = facade.retrieveProxy(MaterialProxy.NAME) as MaterialProxy;
         var _loc3_:int = param1.materialId;
         var _loc4_:Boolean = param1.collectType;
         var _loc5_:int = param1.collectGrade;
         var _loc6_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc7_:Number = Number(MainData.getInstance().userData.belly_num);
         var _loc8_:int = int(MainData.getInstance().groupData.roleModle.level);
         if(_loc4_)
         {
            if(_loc2_.getSurBellyNumById(_loc3_) <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.4"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               return;
            }
            _loc10_ = AllBlueManager.instance.getBellyNum() - _loc2_.getSurBellyNumById(_loc3_);
            if(_loc5_ == 1)
            {
               _loc9_ = AllBlueManager.instance.getGoldBaseGrade1() + _loc10_ * AllBlueManager.instance.getGoldGrowGrade1();
            }
            else if(_loc5_ == 2)
            {
               _loc9_ = AllBlueManager.instance.getGoldBaseGrade2() + _loc10_ * AllBlueManager.instance.getGoldGrowGrade2();
            }
            if(_loc6_ < _loc9_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.9"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               return;
            }
         }
         else
         {
            if(_loc2_.getSurBellyNumById(_loc3_) <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.4"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               return;
            }
            _loc9_ = AllBlueManager.instance.getBellySpend() * _loc8_;
            if(_loc7_ < _loc9_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AllBlue.11"),
                  "textFormat":TextFormatLib.format_0xFFFFFF_14px
               });
               return;
            }
         }
         sendNotification(NoticeConst.CS_COLLECT_ALLBLUE,{
            "collectId":_loc3_,
            "collectType":_loc4_,
            "collectGrade":_loc5_,
            "needMoney":_loc9_
         });
      }
      
      private function attackNewMonster(param1:Event) : void
      {
         var arr:Array;
         var aliveTimes:int;
         var i:int;
         var e:Event = param1;
         var proxy:MaterialProxy = facade.retrieveProxy(MaterialProxy.NAME) as MaterialProxy;
         proxy.monsterId = this._materialWin.theClickedMonsterId;
         arr = proxy.monsterArr;
         aliveTimes = 0;
         i = 0;
         while(i < arr.length)
         {
            if(proxy.monsterId == arr[i].monsterid)
            {
               aliveTimes = int(arr[i].times);
               break;
            }
            i++;
         }
         if(aliveTimes > 0)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("AllBlue.24"),aliveTimes),function():void
            {
               sendNotification(NoticeConst.CS_ATKMONSTER_ALLBLUE);
            },null,0,true);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new MaterialProxy());
         facade.registerCommand(NoticeConst.CS_ENTER_ALLBLUE,AllBlueCommand);
         facade.registerCommand(NoticeConst.CS_COLLECT_ALLBLUE,AllBlueCommand);
         facade.registerCommand(NoticeConst.CS_ATKMONSTER_ALLBLUE,AllBlueCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(MaterialProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ENTER_ALLBLUE);
         facade.removeCommand(NoticeConst.CS_COLLECT_ALLBLUE);
         facade.removeCommand(NoticeConst.CS_ATKMONSTER_ALLBLUE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MaterialProxy = facade.retrieveProxy(MaterialProxy.NAME) as MaterialProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_ALLBLUE:
               this._materialWin.setMaterialData(_loc2_.collectBellyNumInfo);
               sendNotification(NoticeConst.HIDE_CHAT_PANEL);
               sendNotification(NoticeConst.CS_GET_FISH_ORDER_INFO);
               break;
            case NoticeConst.SC_COLLECT_ALLBLUE:
               _loc4_ = int(param1.getBody());
               this._materialWin.updateCollectData(_loc4_,_loc2_.getSurBellyNumById(_loc4_));
               this._materialWin.showGetItems(_loc2_.collectItems);
               break;
            case AllBlueUtil.SC_HIT_MONSTERS:
               this._materialWin.showMonsters(_loc2_.monsterArr,param1.getBody());
               break;
            case NoticeConst.SC_ATKMONSTER_ALLBLUE:
               this._materialWin.resetExploitMc();
               break;
            case NoticeConst.STAGE_RESIZE:
               this._materialWin.stageResize();
               break;
            case AllBlueUtil.UPDATE_ALLBLUE_UPGRADE:
               this._materialWin.updateUpgradeLevel(_loc3_.level,_loc3_.point);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENTER_ALLBLUE,NoticeConst.SC_COLLECT_ALLBLUE,NoticeConst.SC_ATKMONSTER_ALLBLUE,AllBlueUtil.SC_HIT_MONSTERS,NoticeConst.STAGE_RESIZE,AllBlueUtil.UPDATE_ALLBLUE_UPGRADE];
      }
   }
}

