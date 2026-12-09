package pet.mvc.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.pet.PetData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.FusePetCommand;
   import pet.mvc.view.deputyCompound.PetSwallowPane;
   import util.Globalization;
   
   public class PetSwallMediator extends PirateMediator
   {
      
      public static const NAME:String = "PetSwallMediator";
      
      public var deputPet:PetData;
      
      public function PetSwallMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().fuseBtn.addEventListener(MouseEvent.CLICK,this.fuseHandler);
      }
      
      private function fuseHandler(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var petData:PetData = null;
         var petList:Array = null;
         var petArr:Array = null;
         var exp:int = 0;
         var i:int = 0;
         var needExp:int = 0;
         var xmlRoom:XML = null;
         var event:MouseEvent = param1;
         event.stopImmediatePropagation();
         this.deputPet = this.getView().petData;
         if(this.getView().petList.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("deputyPet.33"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            xml = XmlManager.getXml("pet").elements().(@id == this.getView().petData.tid)[0];
            if(this.getView().petData.lv >= int(xml.@levelmax))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.36"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            petData = this.getView().petData;
            petList = MainData.getInstance().petDeputyData.petList;
            petArr = [];
            exp = 0;
            i = 0;
            while(i < petList.length)
            {
               if(petData.id != petList[i].id)
               {
                  if(petList[i].quality < petData.quality)
                  {
                     if(petList[i].lv == 1 && petList[i].lock == 0 && petList[i].id != MainData.getInstance().petDeputyData.cur_pet)
                     {
                        xmlRoom = XmlManager.getXml("pet_room").children()[0];
                        exp = exp + petList[i].maxExp + petList[i].getAllPetExp() * (xmlRoom.@expAdjust / 10000);
                        petArr.push(petList[i]);
                     }
                  }
               }
               i++;
            }
            needExp = petData.getUpgradePetExp() - petData.getAllPetExp();
            if(petArr.length == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.33"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(needExp > exp)
            {
               sendNotification(NoticeConst.CS_SWALLOWALL,this.getView().petData.id);
            }
            else
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.37"),needExp,exp - needExp),function():void
               {
                  sendNotification(NoticeConst.CS_SWALLOWALL,deputPet.id);
               });
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:XML = null;
         var _loc11_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_SWALLOWALL:
               _loc2_ = MainData.getInstance().petDeputyData.getPetDataByPetID(param1.getBody().toString());
               _loc3_ = MainData.getInstance().petDeputyData.petList;
               _loc4_ = [];
               _loc5_ = 0;
               _loc9_ = 0;
               while(_loc9_ < _loc3_.length)
               {
                  if(_loc2_.id != _loc3_[_loc9_].id)
                  {
                     if(_loc3_[_loc9_].quality < _loc2_.quality)
                     {
                        if(_loc3_[_loc9_].lv == 1 && _loc3_[_loc9_].lock == 0 && _loc3_[_loc9_].id != MainData.getInstance().petDeputyData.cur_pet)
                        {
                           _loc10_ = XmlManager.getXml("pet_room").children()[0];
                           _loc5_ = _loc5_ + _loc3_[_loc9_].maxExp + _loc3_[_loc9_].getAllPetExp() * (_loc10_.@expAdjust / 10000);
                           _loc4_.push(_loc3_[_loc9_]);
                        }
                     }
                  }
                  _loc9_++;
               }
               _loc11_ = 0;
               while(_loc11_ < _loc4_.length)
               {
                  _loc8_ = _loc3_.indexOf(_loc4_[_loc11_]);
                  if(_loc8_ != -1)
                  {
                     _loc3_.splice(_loc8_,1);
                  }
                  _loc11_++;
               }
               MainData.getInstance().petDeputyData.getPetDataByPetID(param1.getBody().toString()).exp = MainData.getInstance().petDeputyData.getPetDataByPetID(param1.getBody().toString()).exp + _loc5_;
               _loc6_ = {
                  "petData":MainData.getInstance().petDeputyData.getPetDataByPetID(param1.getBody().toString()),
                  "petList":MainData.getInstance().petDeputyData.petList
               };
               sendNotification(NoticeConst.SC_SWALLOWALLINFO);
               this.getView().updataInfoAll(_loc6_,_loc4_);
               break;
            case NoticeConst.SC_SELFSWALLOWALL:
               _loc7_ = param1.getBody() as Array;
               MainData.getInstance().petDeputyData.getPetDataByPetID(_loc7_[0].id).exp = MainData.getInstance().petDeputyData.getPetDataByPetID(_loc7_[0].id).exp + (_loc7_[1].getAllPetExp() + _loc7_[1].maxExp);
               _loc8_ = int(MainData.getInstance().petDeputyData.petList.indexOf(_loc7_[1]));
               MainData.getInstance().petDeputyData.petList.splice(_loc8_,1);
               _loc6_ = {
                  "petData":MainData.getInstance().petDeputyData.getPetDataByPetID(_loc7_[0].id),
                  "petList":MainData.getInstance().petDeputyData.petList
               };
               sendNotification(NoticeConst.SC_SWALLOWALLINFO);
               this.getView().updataInfo(_loc6_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SWALLOWALL,NoticeConst.SC_SELFSWALLOWALL];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_SWALLOWALL,FusePetCommand);
      }
      
      public function getView() : PetSwallowPane
      {
         return this.viewComponent as PetSwallowPane;
      }
   }
}

