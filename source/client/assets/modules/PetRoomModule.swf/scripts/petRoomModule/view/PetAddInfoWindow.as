package petRoomModule.view
{
   import flash.events.MouseEvent;
   import game.data.pet.PetSkillData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import petRoomModule.view.ui.PetSkillSolt;
   import util.Globalization;
   
   public class PetAddInfoWindow extends PopUpWindow
   {
      
      public static const NAME:String = "PetAddInfoWindow";
      
      private var infoBg:UISkin;
      
      private var titleLb:Label;
      
      public var petInfoLb:Label;
      
      private var canGetSkiLb:Label;
      
      public var newSkill:UIBox;
      
      public var petName:Label;
      
      public var getPetPlace:Label;
      
      public var petIcon:Icon;
      
      public var idGpArr:Array = [];
      
      private var isCopet:Boolean;
      
      private var leftBtn:Button;
      
      private var rightBtn:Button;
      
      private var arrIdIndex:int;
      
      private var txtBg:UISkin;
      
      private var line:UISkin;
      
      public function PetAddInfoWindow()
      {
         super(270,370,null,true);
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.infoBg = UIManager.getUISkin("group_bg");
         this.infoBg.width = 245;
         this.infoBg.height = 325;
         this.infoBg.x = 11;
         this.infoBg.y = 30;
         addChild(this.infoBg);
         this.titleLb = new Label("",TextFormatLib.format_0xebce82_12px,null,true);
         this.titleLb.y = 2;
         this.titleLb.autoSize = "center";
         this.titleLb.width = 270;
         this.addChild(this.titleLb);
         this.petName = new Label("",TextFormatLib.format_0xebce82_12px);
         this.petName.x = 75;
         this.petName.y = 35;
         addChild(this.petName);
         this.petInfoLb = new Label("",TextFormatLib.format_0xebce82_12px);
         this.petInfoLb.x = this.petName.x;
         this.petInfoLb.y = this.petName.y + 25;
         this.petInfoLb.width = 175;
         this.petInfoLb.wordWrap = true;
         this.petInfoLb.multiline = true;
         addChild(this.petInfoLb);
         var _loc1_:UISkin = UIManager.getUISkin("formation_bg");
         _loc1_.setSize(50,50);
         _loc1_.x = 18;
         _loc1_.y = 34;
         addChild(_loc1_);
         this.petIcon = new Icon();
         var _loc2_:String = "itemSmall/labu.png";
         this.petIcon.setData(UrlManager.getItemImgUrl(_loc2_));
         this.petIcon.x = 18;
         this.petIcon.y = 35;
         addChild(this.petIcon);
         this.getPetPlace = new Label("",TextFormatLib.format_0xebce82_12px);
         this.getPetPlace.x = this.petName.x;
         this.getPetPlace.y = 150;
         this.getPetPlace.width = 175;
         this.getPetPlace.wordWrap = true;
         this.getPetPlace.multiline = true;
         addChild(this.getPetPlace);
         this.line = UIManager.getUISkin("line2");
         this.line.width = 220;
         this.line.x = 25;
         this.line.y = 205;
         addChild(this.line);
         this.canGetSkiLb = new Label(Globalization.getString("petSys.23"),TextFormatLib.format_0xebce82_12px,null,true);
         this.canGetSkiLb.y = 210;
         this.canGetSkiLb.x = 18;
         this.txtBg = UIManager.getUISkin("cardExchangeBg");
         this.txtBg.width = 85;
         this.txtBg.x = 18;
         this.txtBg.y = this.canGetSkiLb.y - 2;
         addChild(this.txtBg);
         addChild(this.canGetSkiLb);
         this.line = UIManager.getUISkin("split_line2");
         this.line.width = 220;
         this.line.x = 25;
         this.line.y = 235;
         addChild(this.line);
         this.line = UIManager.getUISkin("line");
         this.line.width = 220;
         this.line.x = 25;
         this.line.y = 345;
         addChild(this.line);
         this.newSkill = new UIBox();
         this.newSkill.x = this.canGetSkiLb.x;
         this.newSkill.y = this.canGetSkiLb.y + this.canGetSkiLb.height + 15;
         this.newSkill.lineMaxChildrenNumber = 7;
         this.newSkill.rowMaxChildrenNumber = 3;
         this.newSkill.lineSpace = 4;
         this.newSkill.rowSpace = 2;
         addChild(this.newSkill);
         this.leftBtn = new Button("",null,15,UIManager.getMultiUISkin("prizeLeftArrow"));
         this.leftBtn.x = -15;
         this.leftBtn.y = 150;
         this.leftBtn.addEventListener(MouseEvent.CLICK,this.leftClickHandler);
         addChild(this.leftBtn);
         this.rightBtn = new Button("",null,15,UIManager.getMultiUISkin("prizeRightArrow"));
         this.rightBtn.x = 273;
         this.rightBtn.y = this.leftBtn.y;
         this.rightBtn.addEventListener(MouseEvent.CLICK,this.rightClickHandler);
         addChild(this.rightBtn);
      }
      
      private function leftClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.arrIdIndex - 1;
         var _loc3_:int = int(this.idGpArr[_loc2_]);
         this.updataText(_loc3_,this.isCopet);
         this.getArrIndex(this.idGpArr,_loc3_);
      }
      
      private function rightClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.arrIdIndex + 1;
         var _loc3_:int = int(this.idGpArr[_loc2_]);
         this.updataText(_loc3_,this.isCopet);
         this.getArrIndex(this.idGpArr,_loc3_);
      }
      
      public function setSkillData(param1:Array, param2:int) : void
      {
         var _loc6_:PetSkillSolt = null;
         this.newSkill.clearAllChild(this.newSkill);
         var _loc3_:Array = param1;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = new PetSkillSolt();
            _loc6_.setData(new PetSkillData({
               "id":_loc3_[_loc5_],
               "lv":1
            }));
            this.newSkill.addChild(_loc6_);
            _loc5_++;
         }
      }
      
      override public function show(param1:Object) : void
      {
         this.idGpArr = param1.idArr;
         this.isCopet = param1.isCopet;
         this.updataText(param1.id,param1.isCopet);
         this.getArrIndex(this.idGpArr,param1.id);
      }
      
      private function updataText(param1:int, param2:Boolean) : void
      {
         var maxId:String = null;
         var petNameStr:String = null;
         var petComeStr:String = null;
         var petDes:String = null;
         var skillStr:String = null;
         var petHeadImg:String = null;
         var skillArr:Array = null;
         var petId:int = param1;
         var isCopet:Boolean = param2;
         maxId = XmlManager.pet.children().(@id == petId).attribute("maxId");
         petNameStr = XmlManager.pet.children().(@id == petId).attribute("name");
         petComeStr = XmlManager.pet.children().(@id == petId).attribute("petHome");
         petDes = XmlManager.pet.children().(@id == petId).attribute("description");
         skillStr = XmlManager.pet.children().(@id == int(maxId)).attribute("canLearnSkills");
         petHeadImg = "itemSmall/" + XmlManager.pet.children().(@id == int(maxId)).attribute("icon");
         skillArr = skillStr.split(",");
         if(isCopet)
         {
            this.titleLb.text = Globalization.getString("copetRoom.7");
            this.petName.htmlText = Globalization.getString("copetRoom.8") + petNameStr;
            this.getPetPlace.htmlText = Globalization.getString("copetRoom.9") + petComeStr;
            this.petInfoLb.htmlText = Globalization.getString("copetRoom.10") + petDes;
         }
         else
         {
            this.titleLb.text = Globalization.getString("pet.15");
            this.petName.htmlText = Globalization.getString("petRoom.4") + petNameStr;
            this.getPetPlace.htmlText = Globalization.getString("petRoom.5") + petComeStr;
            this.petInfoLb.htmlText = Globalization.getString("petRoom.6") + petDes;
         }
         this.petIcon.setData(UrlManager.getItemImgUrl(petHeadImg));
         this.setSkillData(skillArr,1);
      }
      
      public function getArrIndex(param1:Array, param2:int) : void
      {
         this.arrIdIndex = param1.indexOf(String(param2));
         if(this.arrIdIndex == 0)
         {
            this.leftBtn.visible = false;
            this.rightBtn.visible = true;
            if(param1.length == 1)
            {
               this.rightBtn.visible = false;
            }
         }
         else if(this.arrIdIndex == param1.length - 1)
         {
            this.rightBtn.visible = false;
            this.leftBtn.visible = true;
         }
         else
         {
            this.leftBtn.visible = true;
            this.rightBtn.visible = true;
         }
      }
   }
}

