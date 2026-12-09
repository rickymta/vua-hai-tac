package petRoomModule.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import petRoomModule.event.MyEvent;
   import petRoomModule.view.ui.PetGroupBtn;
   import util.Globalization;
   
   public class PetListGroup extends UISprite
   {
      
      public static const MAX_LIST_NUM:int = 8;
      
      public static const EVENT_CHANGE_VALUE:String = "EVENT_CHANGE_VALUE";
      
      private var petListBg:UISkin;
      
      private var _petListTitle:Label;
      
      private var _petListContainer:Sprite;
      
      private var _pageBtn:PageNavigator;
      
      public var _petListInfoArr:Array = [];
      
      private var curClickCardId:int;
      
      private var setectType:String;
      
      private var changeClickArr:Array = [];
      
      private var _curPage:int = 1;
      
      private var _cardListUIArr:Array = [];
      
      public var cardMaxNum:int;
      
      public var ownCardNum:int;
      
      private var cardIdArr:Array = [];
      
      public var hasPetsArr:Array = [];
      
      public var firstOwnNum:int;
      
      public function PetListGroup()
      {
         super();
         this.petListBg = UIManager.getUISkin("pane_bg");
         this.petListBg.width = 145;
         this.petListBg.height = 440;
         addChild(this.petListBg);
         this._petListTitle = new Label(Globalization.getString("pet.22"),TextFormatLib.format_0xebce82_12px,null,true);
         this._petListTitle.y = 2;
         this._petListTitle.autoSize = "center";
         this._petListTitle.width = 145;
         this.addChild(this._petListTitle);
         this._petListContainer = new Sprite();
         this._petListContainer.x = 16;
         this._petListContainer.y = 35;
         addChild(this._petListContainer);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 20;
         this._pageBtn.y = 405;
         addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.initPetListArr();
      }
      
      private function initPetListArr() : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:Object = null;
         var _loc1_:int = int(XmlManager.petRoomXML.pet_illustrations.@maxType);
         var _loc2_:String = Globalization.getString("petRoom.3");
         var _loc3_:int = 0;
         var _loc4_:Object = new Object();
         _loc4_.id = _loc3_;
         _loc4_.name = _loc2_;
         this._petListInfoArr.push(_loc4_);
         var _loc5_:int = 0;
         while(_loc5_ < _loc1_)
         {
            _loc6_ = _loc5_ + 1;
            _loc7_ = "typeName_" + _loc6_;
            _loc8_ = XmlManager.petRoomXML.pet_illustrations.attribute(_loc7_);
            _loc9_ = _loc8_.split("|");
            _loc10_ = _loc9_[0];
            _loc11_ = _loc6_;
            _loc12_ = {
               "id":_loc11_,
               "name":_loc10_
            };
            this._petListInfoArr.push(_loc12_);
            _loc5_++;
         }
         this.setCopyListNum(this._petListInfoArr);
         this.updateListData(this._petListInfoArr,this.hasPetsArr);
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this._petListInfoArr,this.hasPetsArr);
      }
      
      public function setCardCurData(param1:int) : void
      {
         this.curClickCardId = param1;
         this.setectType = this._petListInfoArr[this.curClickCardId].name;
         this.setSelListUI(this._cardListUIArr[this.curClickCardId]);
      }
      
      public function updateListData(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:PetGroupBtn = null;
         var _loc12_:int = 0;
         while(this._petListContainer.numChildren > 0)
         {
            this._petListContainer.removeChildAt(0);
         }
         var _loc4_:int = int(param1.length);
         this._curPage = this._pageBtn.currentPage;
         var _loc5_:int = Math.ceil(_loc4_ / PetListGroup.MAX_LIST_NUM);
         this._pageBtn.init(this._curPage,Math.ceil(_loc4_ / 5));
         var _loc6_:int = this._curPage < _loc5_ ? int(this._curPage * PetListGroup.MAX_LIST_NUM) : _loc4_;
         _loc3_ = (this._curPage - 1) * PetListGroup.MAX_LIST_NUM;
         while(_loc3_ < _loc6_)
         {
            this.ownCardNum = 0;
            if(param1 != null && param1.length != 0)
            {
               _loc7_ = param1[_loc3_];
               if(_loc7_.id == 0)
               {
                  _loc9_ = XmlManager.petRoomXML.pet_illustrations.attribute("id");
               }
               else
               {
                  _loc8_ = "typeID_" + _loc7_.id;
                  _loc9_ = XmlManager.petRoomXML.pet_illustrations.attribute(_loc8_);
               }
               this.cardIdArr = _loc9_.split("|");
               this.cardMaxNum = this.cardIdArr.length;
               _loc10_ = 0;
               while(_loc10_ < this.cardIdArr.length)
               {
                  if(param2.length == 0)
                  {
                     break;
                  }
                  _loc12_ = param2.indexOf(int(this.cardIdArr[_loc10_]));
                  if(_loc12_ != -1)
                  {
                     this.ownCardNum += 1;
                  }
                  _loc10_++;
               }
               _loc11_ = new PetGroupBtn("",UIManager.getMultiUISkin("button_prize"),param1[_loc3_].name);
               _loc11_.text = param1[_loc3_].name + "(" + this.ownCardNum + "/" + this.cardMaxNum + ")";
               _loc11_.offsetY = 11;
               _loc11_.normalTextFormat = _loc11_.checkTextFormat = TextFormatLib.format_0xFFED89_12px;
               _loc11_.y = int(_loc3_ % PetListGroup.MAX_LIST_NUM) * 40 - 10;
               _loc11_.cardId = _loc7_.id;
               _loc11_.x = -10;
               _loc11_.ownPetNum = this.ownCardNum;
               if(_loc7_.id == 0)
               {
                  this.firstOwnNum = int(this.ownCardNum);
               }
               _loc11_.cardName = param1[_loc3_].name;
               this._petListContainer.addChild(_loc11_);
               _loc11_.addEventListener(MouseEvent.CLICK,this.listSelectHandler);
               this.changeClickArr.push(_loc11_);
               if(this.setectType == param1[_loc3_].name)
               {
                  _loc11_.isCheck = true;
               }
               else
               {
                  _loc11_.isCheck = false;
               }
            }
            _loc3_++;
         }
      }
      
      public function setCopyListNum(param1:Array) : void
      {
         var _loc4_:PetGroupBtn = null;
         if(this._cardListUIArr.length == PetListGroup.MAX_LIST_NUM)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc3_ >= PetListGroup.MAX_LIST_NUM)
            {
               return;
            }
            _loc4_ = this._cardListUIArr[_loc3_] == null ? new PetGroupBtn("",UIManager.getMultiUISkin("button_prize")) : this._cardListUIArr[_loc3_];
            this._cardListUIArr[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      private function setSelListUI(param1:PetGroupBtn) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.changeClickArr.length)
         {
            if(this.setectType == this.changeClickArr[_loc2_].cardName)
            {
               this.changeClickArr[_loc2_].isCheck = true;
            }
            else
            {
               this.changeClickArr[_loc2_].isCheck = false;
            }
            _loc2_++;
         }
      }
      
      private function listSelectHandler(param1:MouseEvent) : void
      {
         if(this.setectType == param1.target.cardName)
         {
            return;
         }
         var _loc2_:MyEvent = new MyEvent(EVENT_CHANGE_VALUE);
         _loc2_.obj = param1.target;
         this.dispatchEvent(_loc2_);
         this.setectType = param1.target.cardName;
         this.setSelListUI(param1.target as PetGroupBtn);
      }
   }
}

