package pet.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.pet.PetData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetInfoCommand;
   import pet.mvc.command.PetListCommand;
   import pet.mvc.command.PetQualityCommand;
   import pet.mvc.proxy.CabinRoomProxy;
   import pet.mvc.proxy.PetDataProxy;
   import pet.mvc.view.PetInfoWin;
   import pet.mvc.view.ResetPetWin;
   import pet.mvc.view.petInfo.PetInfoPane;
   import pet.mvc.view.petInfo.PetQualityReiforcePane;
   import util.Globalization;
   
   public class PetInfoMediator extends PirateMediator
   {
      
      public static const NAME:String = "pet.mvc.mediator.PetInfoMediator";
      
      private var selectedPetId:int;
      
      private var resetWin:ResetPetWin;
      
      public function PetInfoMediator(param1:Object = null)
      {
         super(NAME,param1);
         PetInfoWin(param1).showHander = this.showHandler;
         PetInfoPane(param1.petInfo).addEventListener(PetInfoPane.LOCK_SKILL,this.lockSkill_Handler);
         PetInfoPane(param1.petInfo).addEventListener(PetInfoPane.UNLOCK_SKILL,this.unlockSkill_Handler);
         PetInfoPane(param1.petInfo).addEventListener(PetInfoPane.KNOW_SKILL,this.knowSkill_Handler);
         PetInfoPane(param1.petInfo).addEventListener(PetInfoPane.RESET_PET,this.resetPet_Handler);
         PetInfoPane(param1.petInfo).addEventListener(PetInfoPane.RELIFE_PET,this.relifePet_Handler);
         PetQualityReiforcePane(param1.reiforcePane).addEventListener(PetQualityReiforcePane.FRESH_QUALITY,this.freshQualityHandler);
         PetQualityReiforcePane(param1.reiforcePane).addEventListener(PetQualityReiforcePane.ROLLBACK_FRESH,this.rollBackFreshHandler);
         PetQualityReiforcePane(param1.reiforcePane).addEventListener(PetQualityReiforcePane.COMMIT_FRESH,this.commitFreshHandler);
      }
      
      private function commitFreshHandler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_PET_COMMITREFRESH,this.selectedPetId);
      }
      
      private function rollBackFreshHandler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_PET_ROLLBACKREFRESH,this.selectedPetId);
      }
      
      private function freshQualityHandler(param1:DataEvent) : void
      {
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var _loc3_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         var _loc4_:Number = Number(_loc3_.getPetMaxQualityInfoByType(PetData.Q_POW));
         var _loc5_:Number = Number(_loc3_.getPetMaxQualityInfoByType(PetData.Q_SEN));
         var _loc6_:Number = Number(_loc3_.getPetMaxQualityInfoByType(PetData.Q_PHY));
         var _loc7_:Number = Number(_loc3_.getPetMaxQualityInfoByType(PetData.Q_INT));
         if(_loc7_ == 0 || _loc6_ == 0 || _loc4_ == 0 || _loc5_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.31"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc7_ == _loc3_.int_cur && _loc6_ == _loc3_.phy_cur && _loc4_ == _loc3_.pow_cur && _loc5_ == _loc3_.sen_cur)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.117"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc2_.getItemNumByTempID(int(param1.data)) < _loc3_.getCostFoodNum())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("petSys.53"),MessageReceive.getItemColorName(int(param1.data))),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_PET_REFRESHQUALIFICATIONS,{
            "petID":this.selectedPetId,
            "tempID":param1.data
         });
      }
      
      private function showHandler(param1:Object) : void
      {
         this.selectedPetId = int(param1);
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         PetInfoPane(viewComponent.petInfo).setData(_loc2_);
         PetQualityReiforcePane(viewComponent.reiforcePane).setData(_loc2_);
         var _loc3_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         PetQualityReiforcePane(viewComponent.reiforcePane).createRadioGroups(_loc3_.getReinforceFishes());
         GuideManager.getInstance().getRunningGuide(Step.PETINFO,viewComponent);
         MainData.getInstance().petGroupData.addEventListener(Event.CHANGE,this.changePetExpHandler);
      }
      
      private function changePetExpHandler(param1:DataEvent) : void
      {
         if(!viewComponent.stage || int(param1.data) != this.selectedPetId)
         {
            return;
         }
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(param1.data);
         PetInfoPane(viewComponent.petInfo).updatePetUpInfo(_loc2_);
      }
      
      private function unlockSkill_Handler(param1:DataEvent) : void
      {
         var event:DataEvent = param1;
         var selectPet:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         var skillname:String = selectPet.getSkillDataBySKillID(int(event.data)).name;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.47"),skillname),function():void
         {
            sendNotification(NoticeConst.CS_PET_UNLOCKSKILL,{
               "petID":selectedPetId,
               "skillID":event.data
            });
         },null,0,true);
      }
      
      private function resetPet_Handler(param1:Event) : void
      {
         var selectPet:PetData;
         var eggName:String;
         var knowPointsGap:int;
         var needGold:int;
         var eggs:Array;
         var needEggID:int = 0;
         var event:Event = param1;
         if(this.selectedPetId == 0)
         {
            return;
         }
         selectPet = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         needEggID = int(selectPet.reset_needID);
         eggName = ItemManager.getInstance().getItemTemplate(needEggID.toString()).name;
         knowPointsGap = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLvperKnowPoints();
         needGold = Math.floor(selectPet.lv / knowPointsGap) * selectPet.grow_comprehend + 1;
         eggs = MainData.getInstance().bagData.userBag.getItemsByCondition(function(param1:Item):Boolean
         {
            return param1.itemTemplateID == needEggID;
         });
         ItemManager.getInstance().getItemTemplate(needEggID.toString());
         this.resetWin = new ResetPetWin();
         if(!this.resetWin.hasEventListener(ResetPetWin.RESETPET_TYPE))
         {
            this.resetWin.addEventListener(ResetPetWin.RESETPET_TYPE,function(param1:DataEvent):void
            {
               resetWin.removeEventListener(ResetPetWin.RESETPET_TYPE,arguments.callee);
               if(int(param1.data) == ResetPetWin.TYPE_EGG)
               {
                  sendNotification(NoticeConst.CS_PET_RESETPET_BY_EGG,selectedPetId);
               }
               else if(int(param1.data) == ResetPetWin.TYPE_GOLD)
               {
                  sendNotification(NoticeConst.CS_PET_RESETPET_BY_GOLD,selectedPetId);
               }
            });
         }
         this.resetWin.setData(eggName,eggs.length,needGold,MainData.getInstance().userData.gold_num);
         PopUpCenter.addPopUp(Guid.getUID(),this.resetWin,true);
      }
      
      private function knowSkill_Handler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_PET_UNDERSTAND,this.selectedPetId);
         GuideManager.getInstance().nextStep(Step.PETINFO);
         GuideManager.getInstance().nextStep(Step.PETTRAIN);
      }
      
      private function lockSkill_Handler(param1:DataEvent) : void
      {
         var lockedNum:int = 0;
         var vip:int = 0;
         var canLockSkillNum:int = 0;
         var lockNeedGold:int = 0;
         var event:DataEvent = param1;
         var selectPet:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         if(selectPet.getLockSkillNum() < CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getMaxLockSkillLen())
         {
            lockedNum = int(selectPet.getLockSkillNum());
            vip = int(MainData.getInstance().userData.vip);
            canLockSkillNum = int(VIPManager.instance.getVIPDataByVIP(vip).getLockNum());
            if(canLockSkillNum <= lockedNum)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("pet.48"),lockedNum),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else
            {
               lockNeedGold = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getLockNeedGoldByLockNum(lockedNum + 1);
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.49"),lockNeedGold),function():void
               {
                  if(lockNeedGold > MainData.getInstance().userData.gold_num)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("pet.50"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                  }
                  else
                  {
                     sendNotification(NoticeConst.CS_PET_LOCKSKILL,{
                        "petID":selectedPetId,
                        "skillID":event.data
                     });
                  }
               },null,0,true);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.51"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function relifePet_Handler(param1:Event) : void
      {
         var _loc2_:int = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getPetRebornLv();
         var _loc3_:String = StringUtil.substitute(Globalization.getString("pet.54"),_loc2_);
         PopUpCenter.confirmWin(_loc3_,this.confirmRebornPet_Handler,null,0,true);
      }
      
      private function confirmRebornPet_Handler() : void
      {
         var _loc1_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         var _loc2_:int = CabinRoomProxy(facade.retrieveProxy(CabinRoomProxy.NAME)).getPetRebornLv();
         if(_loc1_.lv >= _loc2_)
         {
            sendNotification(NoticeConst.CS_PET_PETREBORN,this.selectedPetId);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("pet.55"),_loc2_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PET_PETREBORN,PetListCommand);
         AppFacade.instance.registerMultiCommand(PetInfoCommand,NoticeConst.CS_PET_LOCKSKILL,NoticeConst.CS_PET_UNLOCKSKILL,NoticeConst.CS_PET_UNDERSTAND,NoticeConst.CS_PET_RESETPET_BY_GOLD,NoticeConst.CS_PET_RESETPET_BY_EGG,NoticeConst.PET_SKILL_POINT);
         AppFacade.instance.registerMultiCommand(PetQualityCommand,NoticeConst.CS_PET_REFRESHQUALIFICATIONS,NoticeConst.CS_PET_COMMITREFRESH,NoticeConst.CS_PET_ROLLBACKREFRESH);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_PET_LOCKSKILL,NoticeConst.CS_PET_UNLOCKSKILL,NoticeConst.CS_PET_RESETPET_BY_GOLD,NoticeConst.CS_PET_RESETPET_BY_EGG,NoticeConst.PET_SKILL_POINT);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_PET_REFRESHQUALIFICATIONS,NoticeConst.CS_PET_COMMITREFRESH,NoticeConst.CS_PET_ROLLBACKREFRESH);
         facade.removeCommand(NoticeConst.CS_PET_PETREBORN);
         MainData.getInstance().petGroupData.removeEventListener(Event.CHANGE,this.changePetExpHandler);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:PetDataProxy = null;
         var _loc4_:PetData = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_PET_DETAILINFO:
               _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(String(param1.getBody()));
               PetInfoPane(viewComponent.petInfo).setData(_loc2_);
               break;
            case NoticeConst.SC_PET_REFRESHQUALIFICATIONS:
               _loc3_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               PetQualityReiforcePane(viewComponent.reiforcePane).updateRadioInfoByTempID(int(param1.getBody()),_loc3_.getItemNumByTempID(int(param1.getBody())));
            case NoticeConst.SC_PET_COMMITREFRESHUPDATE:
            case NoticeConst.SC_PET_ROLLBACKREFRESH:
               _loc4_ = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
               PetQualityReiforcePane(viewComponent.reiforcePane).setData(_loc4_);
               break;
            case NoticeConst.SC_PET_RAPID:
               if(int(param1.getBody()) == this.selectedPetId && Boolean(viewComponent.stage))
               {
                  _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(String(param1.getBody()));
                  PetInfoPane(viewComponent.petInfo).updatePetUpInfo(_loc2_);
               }
               break;
            case NoticeConst.SC_PET_EVOLUTION:
               if(int(param1.getBody()) == this.selectedPetId && Boolean(viewComponent.stage))
               {
                  _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(String(param1.getBody()));
                  PetInfoPane(viewComponent.petInfo).updatePetUpInfo(_loc2_);
                  PetInfoPane(viewComponent.petInfo).updateSKillInfo(_loc2_);
               }
               break;
            case NoticeConst.SC_PET_SKILL_POINT:
               _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(String(param1.getBody()));
               PetInfoPane(viewComponent.petInfo).setData(_loc2_);
               PetInfoPane(viewComponent.petInfo).playSkill();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_DETAILINFO,NoticeConst.SC_PET_REFRESHQUALIFICATIONS,NoticeConst.SC_PET_COMMITREFRESHUPDATE,NoticeConst.SC_PET_ROLLBACKREFRESH,NoticeConst.SC_PET_RAPID,NoticeConst.SC_PET_EVOLUTION,NoticeConst.SC_PET_SKILL_POINT];
      }
   }
}

