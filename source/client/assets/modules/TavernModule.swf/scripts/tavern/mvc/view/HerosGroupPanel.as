package tavern.mvc.view
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.pretigeHero.RecruitHeroData;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import tavern.mvc.events.SelectedHeroEvent;
   import tavern.mvc.mc.PartnerMC;
   import tavern.mvc.mc.PartnersMC;
   import util.Globalization;
   
   public class HerosGroupPanel extends UISprite
   {
      
      public static const EVENT_INVITE:String = "EVENT_INVITE";
      
      public static const EVENT_ACTIVE:String = "EVENT_ACTIVE";
      
      public static const invitePane:int = 0;
      
      public static const activePane:int = 1;
      
      private static const PAGE_NUM:int = 12;
      
      private var currentPane:int;
      
      private var groupMC:PartnersMC;
      
      private var _partners:Array;
      
      private var _partnerDatas:Array;
      
      private var currentPage:int = 1;
      
      private var selectedHero:HeroDetailData;
      
      private var currentMC:int;
      
      private var icons:Array;
      
      private var pagePerNum:int = 12;
      
      private var flag:Boolean;
      
      private var num:int;
      
      public var time:Timer;
      
      private var wordSp:UISprite;
      
      private var mc:PartnerMC;
      
      private var rightLight:MovieClip;
      
      public function HerosGroupPanel()
      {
         super();
         this.groupMC = new PartnersMC();
         addChild(this.groupMC);
         this._partners = new Array();
         this._partnerDatas = new Array();
         this.icons = new Array();
         this.time = new Timer(2500);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:PartnerMC = null;
         var _loc1_:int = 1;
         while(_loc1_ <= 12)
         {
            _loc2_ = new PartnerMC();
            _loc2_.name = "mc_" + _loc1_;
            _loc2_.visible = false;
            _loc2_.buttonMode = true;
            this.groupMC.heroList.addChild(_loc2_);
            _loc2_.addEventListener(MouseEvent.CLICK,this.clickPartner_Handler);
            this._partners.push(_loc2_);
            _loc1_++;
         }
         this.groupMC.need_txt.text = "";
         this.groupMC.invite_btn.visible = false;
         this.groupMC.active_btn.visible = false;
         this.groupMC.pageNavigator_btn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.groupMC.invite_btn.addEventListener(MouseEvent.CLICK,this.clickInviteHandler);
         this.groupMC.active_btn.addEventListener(MouseEvent.CLICK,this.clickActiveHandler);
      }
      
      private function clickInviteHandler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().userData.belly_num < HeroDataUtil.indexHeroRecruitPriceById(this.selectedHero.htid))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("tavern.7"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         dispatchEvent(new DataEvent(EVENT_INVITE,false,false,this.selectedHero.htid.toString()));
      }
      
      private function clickActiveHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(EVENT_ACTIVE,false,false,this.selectedHero.htid.toString()));
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var len:int;
         var i:int;
         var a:int;
         var length:int;
         var j:int = 0;
         var partner:PartnerMC = null;
         var data:HeroDetailData = null;
         var event:PageNavigatorEvent = param1;
         this.time.stop();
         this.mc = null;
         this.currentPage = event.currentPage;
         len = PAGE_NUM;
         i = (this.currentPage - 1) * len;
         a = i;
         length = this.currentPage * len;
         this.deleteActivedIcon();
         while(a < length)
         {
            if(!this._partnerDatas[a])
            {
               this.num = a;
               break;
            }
            a++;
         }
         while(i < length)
         {
            j = i - (this.currentPage - 1) * len;
            partner = this._partners[j];
            partner.unSetToolTip();
            partner.visible = true;
            partner.lbl.visible = false;
            partner.bg1.visible = false;
            if(this._partnerDatas[i])
            {
               this.flag = this._partnerDatas[i] is RecruitHeroData ? true : false;
               data = HeroDetailData(this._partnerDatas[i]);
               this.freshHeroData(partner,data.htid,data.name);
               partner.txt_name.textColor = HeroDataUtil.indexHeroNameColor(data.htid);
               partner.teach_bj.visible = HeroDataUtil.isHeroHasLearnAbleSkill(data.htid);
               if(this.currentMC != -1 && this.currentMC == i)
               {
                  partner.filters = [FilterLib.glow_inner_0xFF9900];
               }
               else
               {
                  partner.filters = [];
               }
               if(this.currentPane == activePane)
               {
                  if(RecruitHeroData(data).actived)
                  {
                     this.addIconforActiveHero(partner);
                  }
                  else if(!RecruitHeroData(data).canAvtive || MainData.getInstance().groupData.roleModle.level < RecruitHeroData(data).openLevel)
                  {
                     if(RecruitHeroData(data).openLevel == 1)
                     {
                        partner.txt_name.textColor = ColorLib.red;
                        partner.setToolTip(StringUtil.substitute(Globalization.getString("tavern.19"),RecruitHeroData(data).needPretige),UISprite.RIGHT_MIDDLE);
                     }
                     else
                     {
                        partner.txt_name.textColor = ColorLib.red;
                        partner.setToolTip(StringUtil.substitute(Globalization.getString("tavern.25"),RecruitHeroData(data).needPretige,RecruitHeroData(data).openLevel),UISprite.RIGHT_MIDDLE);
                     }
                  }
               }
               if(data.htid == MainData.getInstance().tavernData.recuritedHero)
               {
                  this.addGlowIcon(partner);
               }
            }
            else if(i == this.num && this.flag)
            {
               partner.teach_bj.visible = false;
               partner.txt_name.text = "????";
               partner.icon.setData(UrlManager.getUnknowHero());
               this.mc = partner;
               this.time.start();
               this.time.addEventListener(TimerEvent.TIMER,function():void
               {
                  if(int(getTimer() / 5000 % 2) == 0)
                  {
                     if(Boolean(mc.lbl.visible) || Boolean(mc.bg1.visible))
                     {
                        mc.lbl.visible = false;
                        mc.bg1.visible = false;
                     }
                  }
                  else
                  {
                     mc.lbl.visible = true;
                     mc.bg1.visible = true;
                  }
               });
            }
            else
            {
               partner.filters = [];
               partner.visible = false;
            }
            i++;
         }
      }
      
      private function freshHeroData(param1:PartnerMC, param2:int, param3:String) : void
      {
         param1.visible = true;
         Icon(param1.icon).setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param2)));
         param1.txt_name.text = param3;
      }
      
      public function updateActiveHeroStatus(param1:int) : void
      {
         var _loc2_:int = 0;
         if(this.currentPane == activePane)
         {
            RecruitHeroData(this.selectedHero).actived = true;
            _loc2_ = this.currentMC % PAGE_NUM;
            this.addIconforActiveHero(this._partners[_loc2_]);
         }
      }
      
      private function addIconforActiveHero(param1:Sprite) : void
      {
         var _loc2_:UISkin = UIManager.getUISkin("reach");
         _loc2_.y = -5;
         param1.addChild(_loc2_);
         this.icons.push(_loc2_);
      }
      
      private function addGlowIcon(param1:Sprite) : void
      {
         this.rightLight = AssetManager.getMc("RightLight70");
         this.rightLight.x = 40;
         this.rightLight.y = 34;
         param1.addChild(this.rightLight);
      }
      
      private function deleteActivedIcon() : void
      {
         var _loc1_:UISkin = null;
         if(this.icons == null)
         {
            return;
         }
         while(this.icons.length > 0)
         {
            _loc1_ = this.icons.pop();
            _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
         }
         this.rightLight && this.rightLight.parent && this.rightLight.parent.removeChild(this.rightLight);
      }
      
      private function clickPartner_Handler(param1:MouseEvent) : void
      {
         this.resetGlowFilter();
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         var _loc2_:int = int(param1.currentTarget.name.split("_")[1]);
         this.currentMC = (this.currentPage - 1) * PAGE_NUM + _loc2_ - 1;
         this.selectedHero = HeroDetailData(this._partnerDatas[this.currentMC]);
         if(this.selectedHero)
         {
            if(this.currentPane == invitePane)
            {
               this.groupMC.invite_btn.unSetToolTip();
               this.groupMC.invite_btn.filters = [];
               this.groupMC.need_txt.textColor = ColorLib.color_0xfff5ce;
               this.groupMC.invite_btn.addEventListener(MouseEvent.CLICK,this.clickInviteHandler);
               this.groupMC.need_txt.text = HeroDataUtil.indexHeroRecruitPriceById(this.selectedHero.htid).toString();
            }
            else
            {
               this.groupMC.active_btn.unSetToolTip();
               this.groupMC.need_txt.text = RecruitHeroData(this.selectedHero).needPretige.toString();
               this.groupMC.need_txt.textColor = !RecruitHeroData(this.selectedHero).actived && !RecruitHeroData(this.selectedHero).canAvtive ? uint(ColorLib.color_FF0000) : uint(ColorLib.color_0xfff5ce);
               if(Boolean(RecruitHeroData(this.selectedHero).actived) || !RecruitHeroData(this.selectedHero).canAvtive || MainData.getInstance().groupData.roleModle.level < RecruitHeroData(this.selectedHero).openLevel)
               {
                  this.groupMC.active_btn.filters = [FilterLib.enbaleFilter];
                  this.groupMC.active_btn.removeEventListener(MouseEvent.CLICK,this.clickActiveHandler);
                  RecruitHeroData(this.selectedHero).actived && this.groupMC.active_btn.setToolTip(Globalization.getString("tavern.17"));
               }
               else
               {
                  this.groupMC.active_btn.filters = [];
                  this.groupMC.active_btn.addEventListener(MouseEvent.CLICK,this.clickActiveHandler);
               }
            }
         }
         else
         {
            this.groupMC.need_txt.text = "";
            this.groupMC.active_btn.filters = [FilterLib.enbaleFilter];
            this.groupMC.active_btn.removeEventListener(MouseEvent.CLICK,this.clickActiveHandler);
         }
         dispatchEvent(new SelectedHeroEvent(SelectedHeroEvent.SELECTED_HERO_CHANGE,this.selectedHero));
      }
      
      private function drawDarkMask(param1:Number, param2:Number) : Shape
      {
         var _loc3_:Shape = new Shape();
         _loc3_.graphics.beginBitmapFill(new BitmapData(param1,param2,true,0));
         _loc3_.graphics.drawRect(0,0,param1,param2);
         _loc3_.graphics.endFill();
         _loc3_.alpha = 0.3;
         return _loc3_;
      }
      
      public function setData(param1:Array, param2:int, param3:Boolean = false) : void
      {
         this._partnerDatas = param1;
         this.currentPane = param2;
         this.currentMC = -1;
         this.resetState();
         this.resetGlowFilter();
         var _loc4_:int = Math.ceil((param1[0] is HeroDetailData ? param1.length : param1.length + 1) / this.pagePerNum);
         if(this.currentPage == 0)
         {
            this.currentPage = 1;
         }
         if(param3)
         {
            this.currentPage = this.currentPage <= _loc4_ ? this.currentPage : _loc4_;
         }
         else
         {
            this.currentPage = 1;
         }
         this.groupMC.pageNavigator_btn.init(this.currentPage,_loc4_);
         this.changePage_Handler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this.currentPage));
      }
      
      public function resetGlowFilter() : void
      {
         var _loc1_:int = 0;
         if(this.currentMC == -1)
         {
            this._partners[_loc1_].filters = [];
         }
         else
         {
            _loc1_ = this.currentMC % PAGE_NUM;
            if(this._partners[_loc1_])
            {
               this._partners[_loc1_].filters = [];
            }
         }
         this.groupMC.active_btn.filters = [FilterLib.enbaleFilter];
         this.groupMC.invite_btn.filters = [FilterLib.enbaleFilter];
         this.groupMC.invite_btn.removeEventListener(MouseEvent.CLICK,this.clickInviteHandler);
         this.groupMC.active_btn.removeEventListener(MouseEvent.CLICK,this.clickActiveHandler);
         this.groupMC.active_btn.setToolTip(Globalization.getString("tavern.16"));
         this.groupMC.invite_btn.setToolTip(Globalization.getString("tavern.20"));
         this.groupMC.need_txt.text = "";
      }
      
      private function resetState() : void
      {
         if(this.currentPane == invitePane)
         {
            this.groupMC.need_label.text = Globalization.getString("tavern.3");
            this.groupMC.invite_btn.visible = true;
            this.groupMC.active_btn.visible = false;
         }
         else
         {
            this.groupMC.need_label.text = Globalization.getString("tavern.8");
            this.groupMC.invite_btn.visible = false;
            this.groupMC.active_btn.visible = true;
         }
         this.groupMC.need_txt.text = "";
      }
   }
}

