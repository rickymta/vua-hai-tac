package talks.ui
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.HeroDataUtil;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import talks.events.TalkEventEvt;
   import talks.proxy.TalkUIShowDataModel;
   import util.Globalization;
   
   public class CtrlTalk extends Sprite
   {
      
      private var _data:Object;
      
      private var _id:uint = 1;
      
      public var btnRefresh:Button;
      
      public var btnTalk:Button;
      
      public var cc:CtrlTContainer;
      
      public var ico:Icon;
      
      public var lblRewardDes:Label;
      
      private var noOpenContainer:Sprite;
      
      private var openContainer:Sprite = new Sprite();
      
      private var lblOpenLevel:Label;
      
      public var mcTalkRefresh:MovieClip;
      
      public var mcTalkRefreshOver:MovieClip;
      
      public var mcRingLight70:MovieClip;
      
      private var awardItemId:String;
      
      private var _isOpen:Boolean = false;
      
      private var awardName:String = "";
      
      private var generalRewardDesColor:int = 16772489;
      
      public function CtrlTalk(param1:uint)
      {
         super();
         this._id = param1;
         this.cc = new CtrlTContainer(150,180,"");
         addChild(this.cc);
         this.noOpenContainer = new Sprite();
         var _loc2_:UISkin = UIManager.getUISkin("noOpen");
         _loc2_.x = 40;
         _loc2_.y = 30;
         this.noOpenContainer.addChild(_loc2_);
         this.lblOpenLevel = new Label("",TextFormatLib.format_0xff0000_12px);
         this.lblOpenLevel.x = 17;
         this.lblOpenLevel.y = 110;
         this.lblOpenLevel.wordWrap = true;
         this.lblOpenLevel.width = 115;
         this.noOpenContainer.addChild(this.lblOpenLevel);
         this.noOpenContainer.visible = true;
         addChild(this.noOpenContainer);
         this.btnRefresh = new Button(Globalization.getString("talks.25"),null,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnRefresh.setTextOffset(0,-1);
         this.btnRefresh.x = 15;
         this.btnRefresh.y = 145;
         this.openContainer.addChild(this.btnRefresh);
         this.btnTalk = new Button(Globalization.getString("talks.26"),null,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btnTalk.setTextOffset(0,-1);
         this.btnTalk.x = 85;
         this.btnTalk.y = 145;
         this.openContainer.addChild(this.btnTalk);
         var _loc3_:UISkin = UIManager.getUISkin("icon_bg");
         _loc3_.width = 72;
         _loc3_.height = 72;
         _loc3_.x = 39;
         _loc3_.y = 29;
         addChild(_loc3_);
         this.ico = new Icon();
         this.ico.x = 40;
         this.ico.y = 30;
         this.openContainer.addChild(this.ico);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc4_.width = 135;
         _loc4_.height = 26;
         _loc4_.x = 5;
         _loc4_.y = 102;
         this.openContainer.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("talks.27"),TextFormatLib.format_0xFFB932_12px);
         _loc5_.x = 15;
         _loc5_.y = 105;
         this.openContainer.addChild(_loc5_);
         this.lblRewardDes = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.lblRewardDes.x = 45;
         this.lblRewardDes.y = 105;
         this.openContainer.addChild(this.lblRewardDes);
         this.openContainer.visible = false;
         addChild(this.openContainer);
         this.btnRefresh.addEventListener(MouseEvent.CLICK,this.onBtnRefreshClickHandle);
         this.btnTalk.addEventListener(MouseEvent.CLICK,this.onBtnTalkClickHandle);
         this.mcTalkRefresh = AssetManager.getMc("TalksRefresh");
         this.mcTalkRefresh.x = 40;
         this.mcTalkRefresh.y = 30;
         this.mcTalkRefresh.visible = false;
         this.mcTalkRefresh.stop();
         this.openContainer.addChild(this.mcTalkRefresh);
         this.mcTalkRefreshOver = AssetManager.getMc("TalksRefreshOver");
         this.mcTalkRefreshOver.x = 75;
         this.mcTalkRefreshOver.y = 65;
         this.mcTalkRefreshOver.visible = false;
         this.mcTalkRefreshOver.stop();
         this.openContainer.addChild(this.mcTalkRefreshOver);
         this.lblRewardDes.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandle);
         this.lblRewardDes.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         this.mcRingLight70 = AssetManager.getMc("RightLight70");
         addChild(this.mcRingLight70);
         this.mcRingLight70.stop();
         this.mcRingLight70.x = 39 + 35;
         this.mcRingLight70.y = 29 + 35;
         this.mcRingLight70.visible = false;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set title(param1:String) : void
      {
         this.cc.lblTitle.text = param1;
      }
      
      public function set openLevel(param1:int) : void
      {
         this.lblOpenLevel.text = StringUtil.substitute(Globalization.getString("talks.24"),param1);
      }
      
      public function get isOpen() : Boolean
      {
         return this._isOpen;
      }
      
      public function set isOpen(param1:Boolean) : void
      {
         this._isOpen = param1;
         this.noOpenContainer.visible = !param1;
         this.openContainer.visible = param1;
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         if(this.awardName == "itemId")
         {
            IconInfoMC.setContent(ItemManager.getInstance().getItemTemplate(this.awardItemId));
            IconInfoMC.show(new Point(this.stage.mouseX + 10,this.stage.mouseY + 10),0);
         }
      }
      
      private function onRollOutHandle(param1:MouseEvent) : void
      {
         if(this.awardName == "itemId")
         {
            IconInfoMC.hide();
         }
      }
      
      private function onBtnRefreshClickHandle(param1:MouseEvent) : void
      {
         dispatchEvent(new TalkEventEvt(TalkEventEvt.REFRESH,this._id));
      }
      
      private function onBtnTalkClickHandle(param1:MouseEvent) : void
      {
         dispatchEvent(new TalkEventEvt(TalkEventEvt.TALK,this._id,this.lblRewardDes.text));
         param1.stopPropagation();
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function setTalkContent(param1:TalkUIShowDataModel) : void
      {
         var _loc2_:Object = null;
         var _loc5_:IBasicInterface = null;
         if(param1 == null)
         {
            return;
         }
         this.cc.lblTitle.text = param1.eventName;
         _loc2_ = param1.awards[0];
         this._data = _loc2_;
         var _loc3_:String = "";
         var _loc4_:uint = 16772489;
         this.awardName = _loc2_.name;
         switch(_loc2_.name)
         {
            case "itemId":
               this.awardItemId = _loc2_.value;
               _loc5_ = ItemManager.getInstance().getItemTemplate(_loc2_.value);
               _loc3_ = _loc5_.name;
               _loc4_ = uint(ItemQualityInfo.getQualityColor(_loc5_.quality));
               break;
            case "heroId":
               _loc3_ = HeroDataUtil.indexHeroNameBytid(_loc2_.value);
               this.mcRingLight70.play();
               this.mcRingLight70.visible = true;
               break;
            default:
               _loc3_ = TalksTool.getAwardText(_loc2_);
         }
         this.isOpen = true;
         this.lblRewardDes.text = _loc3_;
         this.lblRewardDes.textColor = _loc4_;
         this.ico.setData(UrlManager.getTalkEventUrl(param1.icoUrl));
         this.openContainer.visible = true;
         this.noOpenContainer.visible = false;
      }
      
      public function getAwardName() : String
      {
         return this.awardName;
      }
   }
}

