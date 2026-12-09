package game.modules.user.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.spirit.SpiritData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.town.view.PetAvatar;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SpiritLittleCompItem extends UISprite
   {
      
      private var nameLb:Label;
      
      public var spiritIcon:PetAvatar;
      
      public var equipBtn:Button;
      
      public var equipUI:UISkin;
      
      public var cruUid:String;
      
      public var id:int;
      
      public var curTxt:Label;
      
      public var heroHid:int;
      
      public function SpiritLittleCompItem()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("spiritLittleCompBg");
         addChild(_loc1_);
         this.nameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.nameLb.x = 75 + 10;
         this.nameLb.y = 40;
         addChild(this.nameLb);
         this.spiritIcon = new PetAvatar();
         this.spiritIcon.x = 90 + 15;
         this.spiritIcon.y = 240;
         addChild(this.spiritIcon);
         this.curTxt = new Label("",TextFormatLib.format_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.curTxt.x = 75 + 10;
         this.curTxt.y = 305;
         addChild(this.curTxt);
         this.equipBtn = new Button(Globalization.getString("spirit.69"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.equipBtn.x = 96;
         this.equipBtn.y = 328;
         this.equipBtn.visible = false;
         addChild(this.equipBtn);
         this.equipBtn.addEventListener(MouseEvent.CLICK,this.currCpHandler);
         this.equipUI = UIManager.getUISkin("spiritCur");
         this.equipUI.x = 60;
         this.equipUI.y = 320;
         this.equipUI.visible = false;
         addChild(this.equipUI);
      }
      
      private function currCpHandler(param1:MouseEvent) : void
      {
         if(this.id != this.heroHid)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_SPIRIT_EQUIP,[this.cruUid,this.id]);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.132"),
               "textFormat":TextFormatLib.greenBig_14px
            });
         }
      }
      
      public function setSpiritData(param1:SpiritData, param2:int) : void
      {
         var curXmllist:XMLList;
         var curName:String = null;
         var curQuality:int = 0;
         var curActionId:int = 0;
         var curDemon:int = 0;
         var model:HeroDetailData = null;
         var spirit:SpiritData = param1;
         var hero:int = param2;
         this.id = hero;
         this.cruUid = spirit.uid;
         this.heroHid = spirit.owner;
         if(spirit.owner == 0)
         {
            this.curTxt.text = "";
         }
         else if(spirit.owner == 1)
         {
            this.curTxt.text = StringUtil.substitute(Globalization.getString("expeditionWorld.133"),MainData.getInstance().userData.uname);
         }
         else
         {
            model = MainData.getInstance().groupData.indexHeroByid(spirit.owner);
            this.curTxt.text = StringUtil.substitute(Globalization.getString("expeditionWorld.133"),model.name);
         }
         curXmllist = XmlManager.geniusXml.children().(@id == spirit.id);
         curName = curXmllist.attribute("name");
         curQuality = int(curXmllist.attribute("quality"));
         curActionId = int(curXmllist.attribute("action_tempID"));
         this.nameLb.text = "Lv" + spirit.level + " " + curName;
         this.nameLb.textColor = ItemQualityInfo.getQualityColor(curQuality);
         this.spiritIcon.init(curActionId);
         curDemon = MainData.getInstance().spiritGroupData.equip_elveid;
         if(curDemon == int(spirit.uid))
         {
            this.equipUI.visible = true;
            this.equipBtn.visible = false;
         }
         else
         {
            this.equipUI.visible = false;
            this.equipBtn.visible = true;
         }
      }
   }
}

