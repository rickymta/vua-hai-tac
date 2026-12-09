package petRoomModule.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import petRoomModule.command.PetRoomCommand;
   import petRoomModule.event.MyEvent;
   import petRoomModule.proxy.PetRoomProxy;
   import petRoomModule.view.CopetAddPropertySp;
   import petRoomModule.view.CopetExchangeGp;
   import petRoomModule.view.CopetListGroup;
   import petRoomModule.view.CopetShowGroup;
   import petRoomModule.view.PetAddInfoWindow;
   import petRoomModule.view.PetListGroup;
   import petRoomModule.view.PetRoomWindow;
   import petRoomModule.view.PetShowGroup;
   import petRoomModule.view.ui.PetAddPropertySp;
   import petRoomModule.view.ui.PetExchangeGp;
   import util.Globalization;
   
   public class PetRoomMediator extends PirateMediator
   {
      
      public static const NAME:String = "PetRoomMediator";
      
      private var _petRoomWindow:PetRoomWindow;
      
      private var _petListGroup:PetListGroup;
      
      private var _petShowG:PetShowGroup;
      
      private var infoWindow:PetAddInfoWindow;
      
      private var propertySp:PetAddPropertySp;
      
      public var hasPetIdArr:Array = [];
      
      public var hasGetAwardOb:Object;
      
      private var petExchageGp:PetExchangeGp;
      
      private var hasPetNum:int;
      
      public var petZeroInfoArr:Array = [];
      
      public var petShowInfoArr:Array = [];
      
      public var jugeIndex:int = 0;
      
      public var copetJugeIndex:int = 0;
      
      public var hasCopetIdArr:Array = [];
      
      public var hasCopetAwardOb:Object;
      
      private var hasCopetetNum:int;
      
      public var copetShowInfoArr:Array = [];
      
      public var copetZeroInfoArr:Array = [];
      
      private var copetListGroup:CopetListGroup;
      
      private var copetShowGroup:CopetShowGroup;
      
      private var copetPropertySp:CopetAddPropertySp;
      
      private var copetExhangeGp:CopetExchangeGp;
      
      public function PetRoomMediator(param1:Object = null)
      {
         this._petRoomWindow = param1 as PetRoomWindow;
         super(NAME,this._petRoomWindow);
         this._petRoomWindow.showHander = this.showHandler;
         this._petListGroup = this._petRoomWindow._petListGroup;
         this._petListGroup.addEventListener(PetListGroup.EVENT_CHANGE_VALUE,this.changeValueHandler);
         this._petShowG = this._petRoomWindow._petShowGroup;
         this._petShowG.addEventListener(PetShowGroup.EVENT_PETINFO_REQ,this.petInfoHandler);
         this.propertySp = this._petRoomWindow.propertyValueSp;
         this.petExchageGp = this._petRoomWindow.petExhangeGp;
         this.petExchageGp.addEventListener(PetExchangeGp.EVENT_GET_AWARD,this.getAwardHandler);
         this.copetListGroup = this._petRoomWindow.copetListGroup;
         this.copetListGroup.addEventListener(CopetListGroup.EVENT_CHANGE_VALUE,this.ChangerCopetHandler);
         this.copetShowGroup = this._petRoomWindow.copetShowGroup;
         this.copetShowGroup.addEventListener(CopetShowGroup.EVENT_PETINFO_REQ,this.copetInfoHandler);
         this.copetPropertySp = this._petRoomWindow.copetpropertyValueSp;
         this.copetExhangeGp = this._petRoomWindow.copetExhangeGp;
         this.copetExhangeGp.addEventListener(PetExchangeGp.EVENT_GET_AWARD,this.getCopetAwardHandler);
      }
      
      private function getCopetAwardHandler(param1:MyEvent) : void
      {
         var _loc2_:Object = param1.obj;
         var _loc3_:int = int(_loc2_.id);
         var _loc4_:String = _loc2_.name;
         var _loc5_:int = int(_loc2_.maxNum);
         var _loc6_:int = int(_loc2_.itemNum);
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.20"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GET_COPETROOM_AWARD,{
            "petType":_loc3_,
            "petName":_loc4_,
            "petNum":this.hasCopetetNum
         });
      }
      
      private function copetInfoHandler(param1:MyEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = int(param1.obj._petId);
         var _loc4_:Object = new Object();
         _loc4_.id = _loc2_;
         _loc4_.isCopet = true;
         if(this.copetJugeIndex == 0)
         {
            if(this.copetZeroInfoArr.length == 0)
            {
               _loc3_ = XmlManager.copetRoomXml.petattached_illustrations.attribute("id");
               this.copetZeroInfoArr = _loc3_.split("|");
            }
            _loc4_.idArr = this.copetZeroInfoArr;
         }
         else
         {
            _loc4_.idArr = this.copetShowInfoArr;
         }
         this.infoWindow = new PetAddInfoWindow();
         PopUpCenter.addPopUp(PetAddInfoWindow.NAME,this.infoWindow,true,true,_loc4_);
      }
      
      private function ChangerCopetHandler(param1:MyEvent) : void
      {
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc2_:Object = param1.obj;
         this.copetJugeIndex = _loc2_.cardId;
         var _loc4_:String = _loc2_.cardName;
         var _loc5_:int = int(_loc2_.ownPetNum);
         if(_loc2_.cardId == 0)
         {
            this._petRoomWindow.copetpropertyValueSp.visible = true;
            this._petRoomWindow.copetExhangeGp.visible = false;
            if(this.copetZeroInfoArr.length == 0)
            {
               _loc3_ = XmlManager.copetRoomXml.petattached_illustrations.attribute("id");
               this.copetZeroInfoArr = _loc3_.split("|");
            }
         }
         else
         {
            this._petRoomWindow.copetpropertyValueSp.visible = false;
            this._petRoomWindow.copetExhangeGp.visible = true;
            this.hasCopetetNum = _loc2_.ownPetNum;
            _loc6_ = "typeID_" + _loc2_.cardId;
            _loc3_ = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc6_);
            this.copetShowInfoArr = _loc3_.split("|");
            this.copetExhangeGp.setData(_loc2_.cardId,_loc2_.ownPetNum,_loc2_.cardName,this.hasCopetAwardOb,true);
         }
         this.copetShowGroup.setData(_loc2_.cardId,this.hasCopetIdArr,true);
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_GET_PETROOM_INFO);
         sendNotification(NoticeConst.CS_GET_COPETROOM_INFO);
      }
      
      private function getAwardHandler(param1:MyEvent) : void
      {
         var _loc2_:Object = param1.obj;
         var _loc3_:int = int(_loc2_.id);
         var _loc4_:String = _loc2_.name;
         var _loc5_:int = int(_loc2_.maxNum);
         var _loc6_:int = int(_loc2_.itemNum);
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.20"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GET_PETROOM_AWARD,{
            "petType":_loc3_,
            "petName":_loc4_,
            "petNum":this.hasPetNum
         });
      }
      
      private function petInfoHandler(param1:MyEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = int(param1.obj.obj._petId);
         var _loc4_:Object = new Object();
         _loc4_.id = _loc2_;
         _loc4_.isCopet = false;
         if(this.jugeIndex == 0)
         {
            if(this.petZeroInfoArr.length == 0)
            {
               _loc3_ = XmlManager.petRoomXML.pet_illustrations.attribute("id");
               this.petZeroInfoArr = _loc3_.split("|");
            }
            _loc4_.idArr = this.petZeroInfoArr;
         }
         else
         {
            _loc4_.idArr = this.petShowInfoArr;
         }
         this.infoWindow = new PetAddInfoWindow();
         PopUpCenter.addPopUp(PetAddInfoWindow.NAME,this.infoWindow,true,true,_loc4_);
      }
      
      private function changeValueHandler(param1:MyEvent) : void
      {
         var _loc3_:String = null;
         var _loc6_:String = null;
         var _loc2_:Object = param1.obj;
         this.jugeIndex = _loc2_.cardId;
         var _loc4_:String = _loc2_.cardName;
         var _loc5_:int = int(_loc2_.ownPetNum);
         this._petRoomWindow.hasPetNumTxt.text = StringUtil.substitute(Globalization.getString("petRoom.19"),_loc4_,_loc5_);
         if(_loc2_.cardId == 0)
         {
            this._petRoomWindow.propertyValueSp.visible = true;
            this._petRoomWindow.petExhangeGp.visible = false;
            if(this.petZeroInfoArr.length == 0)
            {
               _loc3_ = XmlManager.petRoomXML.pet_illustrations.attribute("id");
               this.petZeroInfoArr = _loc3_.split("|");
            }
         }
         else
         {
            this._petRoomWindow.propertyValueSp.visible = false;
            this._petRoomWindow.petExhangeGp.visible = true;
            this.hasPetNum = _loc2_.ownPetNum;
            _loc6_ = "typeID_" + _loc2_.cardId;
            _loc3_ = XmlManager.petRoomXML.pet_illustrations.attribute(_loc6_);
            this.petShowInfoArr = _loc3_.split("|");
            this.petExchageGp.setData(_loc2_.cardId,_loc2_.ownPetNum,_loc2_.cardName,this.hasGetAwardOb,true);
         }
         this._petShowG.setData(_loc2_.cardId,this.hasPetIdArr,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_PETROOM_INFO,NoticeConst.SC_GET_PETROOM_AWARD,NoticeConst.SC_GET_COPETROOM_INFO,NoticeConst.SC_GET_COPETROOM_AWARD,NoticeConst.SC_PET_SETSHOWPETID];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_PETROOM_INFO:
               if(this.hasPetIdArr != null)
               {
                  _loc8_ = 0;
                  while(_loc8_ < this.hasPetIdArr.length)
                  {
                     this.hasPetIdArr.shift();
                     _loc8_++;
                  }
               }
               this.hasPetIdArr = [];
               _loc2_ = param1.getBody();
               this.hasPetIdArr = _loc2_.ids;
               this.hasGetAwardOb = _loc2_.prized;
               this.updataNum(_loc2_.ids,this.hasGetAwardOb);
               break;
            case NoticeConst.SC_GET_PETROOM_AWARD:
               _loc3_ = param1.getBody();
               _loc4_ = int(_loc3_.type);
               _loc5_ = _loc3_.prizedOb;
               _loc6_ = _loc3_.typeName;
               _loc7_ = int(_loc3_.hasPetNum);
               this.hasGetAwardOb = _loc5_;
               this.updataExchange(_loc4_,_loc7_,_loc6_,this.hasGetAwardOb);
               break;
            case NoticeConst.SC_GET_COPETROOM_INFO:
               if(this.hasCopetIdArr != null)
               {
                  _loc8_ = 0;
                  while(_loc8_ < this.hasCopetIdArr.length)
                  {
                     this.hasCopetIdArr.shift();
                     _loc8_++;
                  }
               }
               this.hasCopetIdArr = [];
               _loc2_ = param1.getBody();
               if(_loc2_.length != 0)
               {
                  this.hasCopetIdArr = _loc2_.ids;
                  this.hasCopetAwardOb = _loc2_.prized;
                  this.updateCopet(this.hasCopetIdArr,this.hasCopetAwardOb);
               }
               break;
            case NoticeConst.SC_GET_COPETROOM_AWARD:
               _loc3_ = param1.getBody();
               _loc4_ = int(_loc3_.type);
               _loc5_ = _loc3_.prizedOb;
               _loc6_ = _loc3_.typeName;
               _loc7_ = int(_loc3_.hasPetNum);
               this.hasCopetAwardOb = _loc5_;
               this.updataCopetExchange(_loc4_,_loc7_,_loc6_,_loc5_);
               break;
            case NoticeConst.SC_PET_SETSHOWPETID:
               this.copetShowGroup.onPageChange(null);
               this._petShowG.onPageChange(null);
         }
      }
      
      private function updataCopetExchange(param1:int, param2:int, param3:String, param4:Object) : void
      {
         this.copetExhangeGp.setData(param1,param2,param3,param4);
      }
      
      private function updataExchange(param1:int, param2:int, param3:String, param4:Object) : void
      {
         this.petExchageGp.setData(param1,param2,param3,param4);
      }
      
      private function updateCopet(param1:Array, param2:Object) : void
      {
         this.copetListGroup.hasCopetsArr = param1;
         this.copetListGroup.setCardCurData(0);
         this.copetListGroup.updateListData(this.copetListGroup.copetListInfoArr,param1);
         this.copetShowGroup.setData(0,param1,true);
         this.copetPropertySp.AddPropertyValue(this.copetListGroup.firstOwnNum);
         this.copetPropertySp.visible = true;
         this.copetExhangeGp.visible = false;
         this._petRoomWindow.hasCopetNumTxt.text = Globalization.getString("copetRoom.1") + this.copetListGroup.firstOwnNum;
      }
      
      private function updataNum(param1:Array, param2:Object) : void
      {
         this._petListGroup.hasPetsArr = param1;
         this._petListGroup.setCardCurData(0);
         this._petListGroup.updateListData(this._petListGroup._petListInfoArr,param1);
         this._petShowG.setData(0,param1,true);
         this.propertySp.AddPropertyValue(this._petListGroup.firstOwnNum);
         this._petRoomWindow.propertyValueSp.visible = true;
         this._petRoomWindow.petExhangeGp.visible = false;
         this._petRoomWindow.hasPetNumTxt.text = Globalization.getString("petRoom.18") + this._petListGroup.firstOwnNum;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PetRoomProxy());
         facade.registerCommand(NoticeConst.CS_GET_PETROOM_INFO,PetRoomCommand);
         facade.registerCommand(NoticeConst.CS_GET_PETROOM_AWARD,PetRoomCommand);
         facade.registerCommand(NoticeConst.CS_GET_COPETROOM_INFO,PetRoomCommand);
         facade.registerCommand(NoticeConst.CS_GET_COPETROOM_AWARD,PetRoomCommand);
         facade.registerCommand(NoticeConst.CS_PET_SETSHOWPETID,PetRoomCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PetRoomProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ADD_CARD);
         facade.removeCommand(NoticeConst.CS_GET_PETROOM_AWARD);
         facade.removeCommand(NoticeConst.CS_PET_SETSHOWPETID);
      }
   }
}

