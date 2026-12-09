package union.view
{
   import WorldRes.ui.WorldResView;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import union.mediators.UnionMediator;
   import union.view.component.InfoBG;
   import union.view.component.UnionItem;
   import util.Globalization;
   
   public class UnionWindow extends PopUpWindow
   {
      
      public static const NAME:String = "UnionWindow";
      
      private var tabPan:TabPane;
      
      private var unionTitle:UnionTitle;
      
      private var createUnion:Button;
      
      private var requestUnion:Button;
      
      private var pageNavigator:PageNavigator;
      
      private var searchTF:TextInput;
      
      private var searchBtn:Button;
      
      private var selectUnionItem:UnionItem;
      
      private var returnUnionListBtn:Button;
      
      private var noUnion:Label;
      
      private var myUnionView:MyUnionView;
      
      private var requeistionView:RequisitionView;
      
      private var scienceView:GuildSciencePanel;
      
      private var worldResView:WorldResView;
      
      private var win:PopUpWindow;
      
      private var unionListBG:InfoBG;
      
      private var unionItemList:Array;
      
      private const maxPageUnion:int = 12;
      
      private var lastTabIndex:int = -1;
      
      private var unionInfo:Object;
      
      private var applyCount:int = 0;
      
      private var applyflag:Boolean;
      
      private var applyList:Array;
      
      private var unionName:String;
      
      private var noUnionFlag:Boolean;
      
      private var isSearch:Boolean;
      
      private var unionTechViw:UnionTechView;
      
      private var unionShopView:UnionShopView;
      
      private var groupID:int;
      
      public function UnionWindow()
      {
         var _loc8_:UnionItem = null;
         super(685,500);
         this.isLive = true;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_union").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.y = 3;
         _loc1_.x = -2;
         _loc1_.width = 630;
         pane.addChild(_loc1_);
         this.tabPan = new TabPane([Globalization.shijiegonghui,Globalization.gonghuixinxi,Globalization.gonghuikeji,Globalization.ziyuanzhengduo,Globalization.shenqingliebiao,Globalization.getString("unionTechSkill.14"),Globalization.getString("unionShop.1")],0,80);
         this.tabPan.x = 5;
         this.tabPan.y = 20;
         pane.addChild(this.tabPan);
         this.unionListBG = new InfoBG();
         this.unionListBG.setTitle(Globalization.gonghuiliebiao);
         this.unionListBG.setBGSize(660,250);
         this.unionListBG.x = 3;
         this.unionListBG.y = 160;
         this.tabPan.addToTab(this.unionListBG,0);
         this.unionTitle = new UnionTitle();
         this.unionTitle.y = 0;
         this.unionTitle.x = -2;
         this.tabPan.addToTab(this.unionTitle,0);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg");
         _loc2_.x = 18;
         _loc2_.y = 190;
         _loc2_.width = 640;
         _loc2_.height = 101;
         this.tabPan.addToTab(_loc2_,0);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg");
         _loc3_.x = 18;
         _loc3_.y = 296;
         _loc3_.width = 640;
         _loc3_.height = 103;
         this.tabPan.addToTab(_loc3_,0);
         var _loc4_:int = 18;
         var _loc5_:int = 195;
         this.unionItemList = [];
         var _loc6_:int = 0;
         while(_loc6_ < this.maxPageUnion)
         {
            _loc8_ = new UnionItem();
            if(_loc6_ == 6)
            {
               _loc4_ = 18;
               _loc5_ += 110;
            }
            _loc8_.x = _loc4_;
            _loc8_.y = _loc5_;
            _loc4_ += 105;
            this.tabPan.addToTab(_loc8_,0);
            _loc8_.visible = false;
            this.unionItemList.push(_loc8_);
            _loc6_ += 1;
         }
         this.createUnion = new Button(Globalization.chuangjiangonghui,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.createUnion.x = 20;
         this.createUnion.y = 415;
         this.createUnion.setTextOffset(0,-2);
         this.tabPan.addToTab(this.createUnion,0);
         this.requestUnion = new Button(Globalization.shenqingruhui,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.requestUnion.x = 110;
         this.requestUnion.y = 415;
         this.requestUnion.setTextOffset(0,-2);
         this.tabPan.addToTab(this.requestUnion,0);
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 280;
         this.pageNavigator.y = 415;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.tabPan.addToTab(this.pageNavigator,0);
         this.searchTF = new TextInput("",120,TextFormatLib.format_0xfff5ce_12px);
         this.searchTF.x = 440;
         this.searchTF.y = 415;
         this.searchTF.maxChars = 8;
         this.searchTF.width = 120;
         this.tabPan.addToTab(this.searchTF,0);
         var _loc7_:UISkin = UIManager.getUISkin("magnifier");
         _loc7_.x = 545;
         _loc7_.y = 419;
         this.tabPan.addToTab(_loc7_,0);
         this.searchBtn = new Button(Globalization.gonghuisousuo,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.searchBtn.x = 570;
         this.searchBtn.y = 415;
         this.searchBtn.setTextOffset(0,-2);
         this.tabPan.addToTab(this.searchBtn,0);
         this.returnUnionListBtn = new Button(Globalization.fanhuisousuo,null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.returnUnionListBtn.x = 555;
         this.returnUnionListBtn.y = 164;
         this.returnUnionListBtn.setTextOffset(0,-2);
         this.tabPan.addToTab(this.returnUnionListBtn,0);
         this.returnUnionListBtn.visible = false;
         this.noUnion = new Label(ResourceManager.getInstance().getString("Globalization","union.132"),TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727],false);
         this.noUnion.autoSize = "center";
         this.noUnion.x = 245;
         this.noUnion.y = 270;
         this.noUnion.width = 200;
         this.noUnion.height = 25;
         this.noUnion.visible = false;
         this.addChild(this.noUnion);
         this.myUnionView = new MyUnionView();
         this.tabPan.addToTab(this.myUnionView,1);
         this.requeistionView = new RequisitionView();
         this.tabPan.addToTab(this.requeistionView,4);
         this.scienceView = new GuildSciencePanel();
         this.tabPan.addToTab(this.scienceView,2);
         this.worldResView = new WorldResView();
         this.tabPan.addToTab(this.worldResView,3);
         AppFacade.instance.registerMediator(new UnionMediator(this));
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.closeHander = this.closeHandler;
      }
      
      private function closeHandler() : void
      {
         this.returnUnionListBtn.visible = false;
         this.isSearch = false;
         this.searchTF.text = "";
      }
      
      public function applyResult() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
      }
      
      public function setPosition(param1:int) : void
      {
         this.visible = true;
         this.myUnionView.setPosition(param1);
         if(param1 == 0)
         {
            this.tabPan.setTabVisible(4,false);
         }
         else
         {
            this.tabPan.setTabVisible(4,true);
         }
      }
      
      public function setGoldDonate(param1:Number) : void
      {
         this.myUnionView.setGoldDonate(param1);
      }
      
      public function setSelectIndex(param1:int) : void
      {
         this.tabPan.selectedIndex = param1;
      }
      
      public function setActive(param1:Boolean) : void
      {
         this.returnUnionListBtn.visible = false;
         this.isSearch = false;
         this.unionListBG.setTitle(Globalization.gonghuiliebiao);
         if(this.win != null)
         {
            this.win.close();
         }
         if(!param1)
         {
            this.tabPan.selectedIndex = 0;
            this.myUnionView.setUnionMemberPage(1);
         }
         else
         {
            this.tabPan.selectedIndex = 1;
         }
         this.lastTabIndex = -1;
         this.createUnion.enabled = !param1;
         this.requestUnion.enabled = !param1;
         this.tabPan.setTabVisible(1,param1);
         this.tabPan.setTabVisible(2,param1);
         this.tabPan.setTabVisible(3,param1);
         this.tabPan.setTabVisible(4,param1);
         this.tabPan.setTabVisible(5,param1);
         this.tabPan.setTabVisible(6,param1);
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         if(this.isSearch)
         {
            AppFacade.instance.sendNotification(NoticeConst.UNION_GETGUILDBYNAME,[this.searchTF.text,(this.pageNavigator.currentPage - 1) * this.maxPageUnion,this.maxPageUnion]);
         }
         else if(this.pageNavigator.currentPage == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.GET_UNIONLIST,this.getCountByPage());
         }
      }
      
      private function onMouseClickHandler(param1:Event) : void
      {
         var _loc2_:UnionItem = null;
         if(param1.target.parent == this.tabPan)
         {
            this.isSearch = false;
            this.unionListBG.setTitle(Globalization.gonghuiliebiao);
            this.returnUnionListBtn.visible = false;
            this.searchTF.text = "";
            if(this.lastTabIndex == 3 && this.tabPan.selectedIndex != 3)
            {
               this.worldResView.stopTimer();
            }
            if(this.lastTabIndex == this.tabPan.selectedIndex)
            {
               return;
            }
            this.lastTabIndex = this.tabPan.selectedIndex;
            switch(this.tabPan.selectedIndex)
            {
               case 0:
                  if(this.pageNavigator.currentPage != 1)
                  {
                     this.pageNavigator.currentPage = 1;
                  }
                  if(this.isSearch)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.UNION_GETGUILDBYNAME,[this.searchTF.text,(this.pageNavigator.currentPage - 1) * this.maxPageUnion,this.maxPageUnion]);
                  }
                  else if(this.pageNavigator.currentPage == 1)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.GET_UNIONLIST,this.getCountByPage());
                  }
                  break;
               case 1:
                  AppFacade.instance.sendNotification(NoticeConst.GET_UNIONINFO);
                  AppFacade.instance.sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[0,10]);
                  this.myUnionView.setUnionMemberPage(1);
                  break;
               case 2:
                  AppFacade.instance.sendNotification(NoticeConst.GET_UNIONINFO);
                  break;
               case 3:
                  AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_GET_MEMBER_ROLETYPE);
                  break;
               case 4:
                  if(this.requeistionView.pageNavigator.currentPage != 1)
                  {
                     this.requeistionView.pageNavigator.currentPage = 1;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.GET_APPLY_LIST,[0,13]);
                  break;
               case 5:
                  this.refreshUnionSkillComp();
                  break;
               case 6:
                  this.refreshUnionShopView();
            }
         }
         else if(this.unionItemList.indexOf(param1.target.parent) >= 0)
         {
            for each(_loc2_ in this.unionItemList)
            {
               _loc2_.setFilter();
            }
            this.selectUnionItem = param1.target.parent as UnionItem;
            if(this.selectUnionItem.isApply && MainData.getInstance().userData.guild_id == 0)
            {
               this.requestUnion.text = Globalization.quxiaoshenqing;
               this.requestUnion.enabled = true;
               this.applyflag = false;
            }
            else
            {
               this.applyflag = true;
               this.requestUnion.text = Globalization.shenqingruhui;
               if(this.applyCount == 3)
               {
                  this.requestUnion.enabled = false;
               }
            }
            this.selectUnionItem.setFilter([FilterLib.glow_inner_0xFF9900]);
            AppFacade.instance.sendNotification(NoticeConst.GET_UNION_INFO_BYID,this.selectUnionItem.unionID);
         }
         else if(param1.target == this.createUnion)
         {
            if(MainData.getInstance().userData.group_id == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":ResourceManager.getInstance().getString("Globalization","union.133")});
               return;
            }
            this.win = new CreateUnionWindow([Globalization.gonghuimingcheginfo,Globalization.huafeibeili10000],this.createUnionOK);
            PopUpCenter.addPopUp("createUinon",this.win,true,true);
         }
         else if(param1.target == this.requestUnion)
         {
            if(this.selectUnionItem != null)
            {
               if(this.applyflag)
               {
                  if(MainData.getInstance().userData.group_id == this.groupID)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.APPLY_UNION,this.selectUnionItem.unionID);
                  }
                  else if(MainData.getInstance().userData.group_id == 0)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.meiyouzhenying});
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.butongzhiyingshenqing});
                  }
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.UNAPPLY_UNION,this.selectUnionItem.unionID);
               }
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.jiaruxuanze});
            }
         }
         else if(param1.target == this.searchBtn)
         {
            if(this.searchTF.text != "")
            {
               AppFacade.instance.sendNotification(NoticeConst.UNION_GETGUILDBYNAME,[this.searchTF.text,0,12]);
               this.isSearch = true;
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.sousuoinfo});
            }
         }
         else if(param1.target == this.returnUnionListBtn)
         {
            this.unionListBG.setTitle(Globalization.gonghuiliebiao);
            this.returnUnionListBtn.visible = false;
            this.isSearch = false;
            AppFacade.instance.sendNotification(NoticeConst.GET_UNION_APPLY_LIST);
         }
      }
      
      public function refreshUnionShopView() : void
      {
         if(this.unionShopView)
         {
            this.unionShopView.dispose();
         }
         this.unionShopView = new UnionShopView();
         this.unionShopView.x = -10;
         this.unionShopView.y = 10;
         this.tabPan.addToTab(this.unionShopView,6);
         var _loc1_:int = int(XmlManager.unionShopXml.children()[0].attribute("shop_needlevel"));
         var _loc2_:int = int(XmlManager.unionShopXml.children()[0].attribute("shop_guildlevel"));
         if(!(MainData.getInstance().groupData.roleModle.level < _loc1_ || MainData.getInstance().guildData.guild_level < _loc2_))
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_GET_MYSTERYSHOP_INFO);
         }
      }
      
      public function refreshUnionSkillComp() : void
      {
         if(this.unionTechViw)
         {
            this.unionTechViw.dispose();
         }
         this.unionTechViw = new UnionTechView();
         this.unionTechViw.x = -10;
         this.unionTechViw.y = 10;
         this.tabPan.addToTab(this.unionTechViw,5);
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < XmlManager.unionSkillXml.children().length())
         {
            _loc1_.push(int(XmlManager.unionSkillXml.children()[_loc2_].attribute("openlevel")));
            _loc2_++;
         }
         _loc1_.sort(Array.NUMERIC);
         var _loc3_:int = int(_loc1_[0]);
         if(MainData.getInstance().groupData.roleModle.level >= _loc3_)
         {
            AppFacade.instance.sendNotification(NoticeConst.TO_GET_REFRESH_UNIONTECHINFO);
         }
      }
      
      private function createUnionOK(param1:String) : void
      {
         if(param1.length > 6)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.mingziguochang});
            return;
         }
         if(param1.indexOf(" ") >= 0 || param1.indexOf("　") >= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.mingzibuhefa});
            return;
         }
         if(param1 == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.gonghuimingcheginfo});
            return;
         }
         this.unionName = param1;
         AppFacade.instance.sendNotification(NoticeConst.CREATE_UNION,param1);
      }
      
      public function setWorldUnionList(param1:Array, param2:int) : void
      {
         var _loc3_:UnionItem = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         param2 += this.applyCount;
         if(this.pageNavigator.currentPage == 1 && !this.isSearch)
         {
            _loc5_ = int(this.unionItemList.length);
            _loc6_ = this.applyCount;
            while(_loc6_ < _loc5_)
            {
               _loc3_ = this.unionItemList[_loc6_];
               _loc3_.setFilter();
               _loc3_.visible = false;
               _loc6_ += 1;
            }
            if(MainData.getInstance().userData.guild_id > 0)
            {
               param2 += 1;
               param1 = [{
                  "guild_level":this.unionInfo.guild_level,
                  "name":this.unionInfo.name,
                  "current_emblem_id":this.unionInfo.current_emblem_id,
                  "guild_id":this.unionInfo.guild_id
               }].concat(param1);
            }
            _loc7_ = int(param1.length);
            _loc8_ = 0;
            while(_loc8_ < this.maxPageUnion)
            {
               _loc3_ = this.unionItemList[_loc8_ + this.applyCount];
               if(_loc3_ == null)
               {
                  break;
               }
               if(param1[_loc8_] != null)
               {
                  _loc3_.setUnionValues(param1[_loc8_].guild_level.toString(),param1[_loc8_].name.toString(),UrlManager.getEmblemUrl(int(param1[_loc8_].current_emblem_id)),int(param1[_loc8_].guild_id),false);
                  _loc3_.setFilter(null);
                  _loc3_.visible = true;
                  if(this.applyCount == 0 && _loc8_ == 0)
                  {
                     _loc3_.emblem.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
                  }
               }
               else
               {
                  _loc3_.visible = false;
                  _loc3_.setFilter(null);
               }
               _loc8_ += 1;
            }
         }
         else
         {
            if(param1.length <= 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.sousuocuowu});
               this.isSearch = false;
               return;
            }
            if(this.isSearch)
            {
               this.unionListBG.setTitle(ResourceManager.getInstance().getString("Globalization","union.134"));
            }
            else
            {
               this.unionListBG.setTitle(Globalization.gonghuiliebiao);
            }
            this.returnUnionListBtn.visible = this.isSearch;
            if(MainData.getInstance().userData.guild_id > 0)
            {
               param2 += 1;
            }
            _loc9_ = 0;
            while(_loc9_ < this.unionItemList.length)
            {
               _loc3_ = this.unionItemList[_loc9_] as UnionItem;
               if(param1[_loc9_] != null)
               {
                  if(this.applyList.indexOf(int(param1[_loc9_].guild_id)) >= 0)
                  {
                     _loc3_.setUnionValues(param1[_loc9_].guild_level.toString(),param1[_loc9_].name.toString(),UrlManager.getEmblemUrl(int(param1[_loc9_].current_emblem_id)),int(param1[_loc9_].guild_id),true);
                  }
                  else
                  {
                     _loc3_.setUnionValues(param1[_loc9_].guild_level.toString(),param1[_loc9_].name.toString(),UrlManager.getEmblemUrl(int(param1[_loc9_].current_emblem_id)),int(param1[_loc9_].guild_id),false);
                  }
                  _loc3_.setFilter();
                  _loc3_.visible = true;
                  if(_loc9_ == 0)
                  {
                     _loc3_.emblem.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
                  }
               }
               else
               {
                  _loc3_.visible = false;
                  _loc3_.setFilter();
               }
               _loc9_ += 1;
            }
         }
         var _loc4_:uint = Math.ceil((param2 + this.applyCount) / this.maxPageUnion);
         if(_loc4_ == 0)
         {
            _loc4_ = 1;
         }
         if(this.pageNavigator.currentPage > _loc4_)
         {
            this.pageNavigator.currentPage = _loc4_;
         }
         if(param1.length > 0)
         {
            this.noUnionFlag = false;
         }
         else
         {
            this.noUnionFlag = true;
         }
         this.pageNavigator.totalPage = _loc4_;
         this.noUnion.visible = this.noUnionFlag;
         this.visible = true;
      }
      
      public function setApplyUnionList(param1:Array) : void
      {
         var _loc4_:UnionItem = null;
         var _loc5_:int = 0;
         this.applyList = [];
         var _loc2_:int = int(param1.length);
         if(_loc2_ > 0)
         {
            this.noUnionFlag = false;
         }
         else
         {
            this.noUnionFlag = true;
         }
         this.applyCount = _loc2_;
         var _loc3_:int = int(this.unionItemList.length);
         if(this.pageNavigator.currentPage == 1)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = this.unionItemList[_loc5_] as UnionItem;
               if(param1[_loc5_] != null)
               {
                  this.applyList.push(int(param1[_loc5_].guild_id));
                  _loc4_.setUnionValues(param1[_loc5_].guild_level.toString(),param1[_loc5_].name.toString(),UrlManager.getEmblemUrl(int(param1[_loc5_].current_emblem_id)),int(param1[_loc5_].guild_id),true);
                  _loc4_.visible = true;
                  _loc4_.setFilter(null);
                  if(_loc5_ == 0)
                  {
                     _loc4_.emblem.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
                  }
               }
               _loc5_ += 1;
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.GET_UNIONLIST,this.getCountByPage());
      }
      
      public function setUnionInfoByID(param1:Object) : void
      {
         this.groupID = int(param1.group_id);
         this.unionTitle.setUnionInfo(param1.president_uid,param1.name,param1.presidentUname,param1.worldRank,param1.groupRank,param1.guild_level,param1.va_info.slogan,param1.currMemberNum + "/" + param1.maxMemberNum,UrlManager.getGroupByID(int(param1.group_id)),UrlManager.getEmblemUrl(int(param1.current_emblem_id)));
      }
      
      public function unionNameRefresh(param1:String) : void
      {
         this.myUnionView.changeUnionName(param1);
      }
      
      public function createUnionResult() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.chuanjianchenggong,this.unionName)});
      }
      
      private function getCountByPage() : Array
      {
         if(MainData.getInstance().userData.guild_id > 0)
         {
            if(this.pageNavigator.currentPage == 1)
            {
               return [(this.pageNavigator.currentPage - 1) * this.maxPageUnion,this.maxPageUnion];
            }
            return [(this.pageNavigator.currentPage - 1) * this.maxPageUnion - 1,this.maxPageUnion];
         }
         if(this.pageNavigator.currentPage == 1)
         {
            return [(this.pageNavigator.currentPage - 1) * this.maxPageUnion,this.pageNavigator.currentPage * this.maxPageUnion - this.applyCount];
         }
         return [(this.pageNavigator.currentPage - 1) * this.maxPageUnion - this.applyCount,this.maxPageUnion];
      }
      
      public function setApplyList(param1:Array, param2:int) : void
      {
         this.requeistionView.setRequisitionList(param1,param2);
      }
      
      public function setUnionInfo(param1:Object) : void
      {
         this.worldResView.guildLevel = param1.guild_level;
         MainData.getInstance().guildData.guild_level = param1.guild_level;
         this.unionInfo = param1;
         this.myUnionView.setUnionInfo(param1);
      }
      
      public function updateRequest() : void
      {
         this.requeistionView.updateRequest();
      }
      
      public function updateMemberList(param1:Array, param2:int) : void
      {
         this.myUnionView.setUnionMember(param1,param2);
      }
      
      public function updateMemberMax() : void
      {
         this.myUnionView.updateMemberMax();
      }
      
      public function updateMember() : void
      {
         this.myUnionView.updateMember();
      }
   }
}

