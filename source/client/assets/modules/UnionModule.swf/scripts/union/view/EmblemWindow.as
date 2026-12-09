package union.view
{
   import flash.events.MouseEvent;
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
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import union.view.component.EmblemItem;
   import union.view.component.InfoBG;
   import util.Globalization;
   
   public class EmblemWindow extends PopUpWindow
   {
      
      public static const NAME:String = "EmblemWindow";
      
      private var scoreTF:Label;
      
      private var pageNavigator:PageNavigator;
      
      private var buyBtn:Button;
      
      private var setDefaultBtn:Button;
      
      private var lvlEmblemList:Array;
      
      private var scoreEmblemList:Array;
      
      private var _reward_point:int;
      
      private var xmlListscore:XMLList;
      
      private var selectItem:EmblemItem;
      
      public function EmblemWindow()
      {
         var infoBg1:InfoBG;
         var infoBg2:InfoBG = null;
         var textSK:UISkin = null;
         var infoTF:Label = null;
         var lvlX:int = 0;
         var lvlY:int = 0;
         var xmlList:XMLList = null;
         var emblemItem:EmblemItem = null;
         var len:int = 0;
         var i:int = 0;
         var scoreX:int = 0;
         var scoreY:int = 0;
         var lensocre:int = 0;
         var z:int = 0;
         super(605,500);
         this.isLive = true;
         this.allowDrag = true;
         this.title = Globalization.huihui;
         infoBg1 = new InfoBG();
         infoBg1.setTitle(Globalization.dengjihuihui);
         infoBg1.setBGSize(580,200);
         infoBg1.x = 8;
         infoBg1.y = 0;
         pane.addChild(infoBg1);
         infoBg2 = new InfoBG();
         infoBg2.setTitle(Globalization.jifenhuihui);
         infoBg2.setBGSize(580,215);
         infoBg2.x = 8;
         infoBg2.y = 210;
         pane.addChild(infoBg2);
         textSK = UIManager.getUISkin("level_bg");
         textSK.width = 140;
         textSK.x = 26;
         textSK.y = 433;
         this.addChild(textSK);
         infoTF = new Label(Globalization.suoxujifen,TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         infoTF.x = 30;
         infoTF.y = 433;
         this.addChild(infoTF);
         this.scoreTF = new Label("",TextFormatLib.format_verdana_0xfff5ce_12px,[FilterLib.glow_0x272727]);
         this.scoreTF.x = 92;
         this.scoreTF.y = 433;
         this.addChild(this.scoreTF);
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangaHandler);
         this.pageNavigator.x = 255;
         this.pageNavigator.y = 433;
         this.addChild(this.pageNavigator);
         this.buyBtn = new Button(Globalization.goumai,null,75);
         this.buyBtn.x = 220;
         this.buyBtn.y = 465;
         this.buyBtn.enabled = false;
         this.addChild(this.buyBtn);
         this.setDefaultBtn = new Button(Globalization.shezhimoren,null,75);
         this.setDefaultBtn.x = 320;
         this.setDefaultBtn.y = 465;
         this.setDefaultBtn.enabled = false;
         this.addChild(this.setDefaultBtn);
         lvlX = 28;
         lvlY = 70;
         xmlList = XmlManager.unionEmblem.emblem.(@type == "1");
         this.lvlEmblemList = [];
         len = xmlList.length();
         i = 0;
         while(i < len)
         {
            if(i % 7 == 0 && i != 0)
            {
               lvlX = 28;
               lvlY += 80;
            }
            emblemItem = new EmblemItem();
            emblemItem.x = lvlX;
            emblemItem.y = lvlY;
            lvlX += 80;
            emblemItem.doubleClickEnabled = true;
            this.addChild(emblemItem);
            emblemItem.setEmblemInfo(xmlList[i].@id,UrlManager.getEmblemUrl(xmlList[i].@id),"Lv." + xmlList[i].@lvl,int(xmlList[i].@lvl),0,xmlList[i].@emname);
            this.lvlEmblemList.push(emblemItem);
            i += 1;
         }
         this.xmlListscore = XmlManager.unionEmblem.emblem.(@type == "2");
         scoreX = 28;
         scoreY = 278;
         this.scoreEmblemList = [];
         lensocre = this.xmlListscore.length();
         this.pageNavigator.currentPage = 1;
         this.pageNavigator.totalPage = Math.ceil(lensocre / 14);
         z = 0;
         while(z < 14)
         {
            if(z % 7 == 0 && z != 0)
            {
               scoreX = 28;
               scoreY += 80;
            }
            if(this.xmlListscore[z] != null)
            {
               emblemItem = new EmblemItem();
               emblemItem.x = scoreX;
               emblemItem.y = scoreY;
               scoreX += 80;
               emblemItem.doubleClickEnabled = true;
               this.addChild(emblemItem);
               emblemItem.setEmblemInfo(this.xmlListscore[z].@id,UrlManager.getEmblemUrl(this.xmlListscore[z].@id),"",0,int(this.xmlListscore[z].@score),this.xmlListscore[z].@emname);
               emblemItem.isLock = true;
               this.scoreEmblemList.push(emblemItem);
            }
            z += 1;
         }
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.addEventListener(MouseEvent.DOUBLE_CLICK,this.onDoubleClickHandler);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:EmblemItem = null;
         var _loc3_:EmblemItem = null;
         if(this.lvlEmblemList.indexOf(param1.target) >= 0)
         {
            _loc2_ = param1.target as EmblemItem;
            if(this.selectItem != null)
            {
               this.selectItem.selected = false;
            }
            this.selectItem = _loc2_;
            this.selectItem.selected = true;
            this.scoreTF.htmlText = "";
            this.buyBtn.enabled = false;
            if(this.selectItem._isSetDefault)
            {
               this.setDefaultBtn.enabled = true;
            }
            if(this.selectItem.isDeficient)
            {
               this.setDefaultBtn.enabled = false;
            }
            if(this.selectItem.isDefault)
            {
               this.setDefaultBtn.enabled = false;
            }
         }
         else if(this.scoreEmblemList.indexOf(param1.target) >= 0)
         {
            _loc3_ = param1.target as EmblemItem;
            if(this.selectItem != null)
            {
               this.selectItem.selected = false;
            }
            this.selectItem = _loc3_;
            this.selectItem.selected = true;
            this.scoreTF.htmlText = "" + this.selectItem._score;
            if(this.selectItem.isLock)
            {
               this.buyBtn.enabled = true;
               this.setDefaultBtn.enabled = false;
            }
            else
            {
               this.buyBtn.enabled = false;
               this.setDefaultBtn.enabled = true;
            }
            if(this.selectItem.isDefault)
            {
               this.buyBtn.enabled = false;
               this.setDefaultBtn.enabled = false;
            }
         }
         else if(param1.target == this.buyBtn)
         {
            if(this.selectItem == null)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.goumaiinfo});
            }
            else if(this.scoreEmblemList.indexOf(this.selectItem) >= 0 && this.selectItem.isLock)
            {
               if(this.selectItem._score > this._reward_point)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.jifenbuzu});
                  return;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.shifougoumai,this.selectItem._emblemName,this.selectItem._score),this.OKFun,null,0,true);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.goumaierror});
            }
         }
         else if(param1.target == this.setDefaultBtn)
         {
            if(this.selectItem != null)
            {
               if(!this.selectItem.isLock)
               {
                  AppFacade.instance.sendNotification(NoticeConst.UNION_SETDEFAULTEMBLEM,this.selectItem._id);
               }
            }
         }
      }
      
      private function onDoubleClickHandler(param1:MouseEvent) : void
      {
         if(this.scoreEmblemList.indexOf(param1.target) >= 0)
         {
            if(Boolean(param1.target.isLock) && !this.selectItem.isDefault)
            {
               if(this.selectItem._score > this._reward_point)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.jifenbuzu});
                  return;
               }
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.shifougoumai,this.selectItem._emblemName,this.selectItem._score),this.OKFun,null,0,true);
            }
            else if(!param1.target.isLock && !this.selectItem.isDefault)
            {
               AppFacade.instance.sendNotification(NoticeConst.UNION_SETDEFAULTEMBLEM,this.selectItem._id);
            }
         }
         else if(this.lvlEmblemList.indexOf(param1.target) >= 0)
         {
            if(this.selectItem._isSetDefault && !this.selectItem.isDefault)
            {
               AppFacade.instance.sendNotification(NoticeConst.UNION_SETDEFAULTEMBLEM,this.selectItem._id);
            }
         }
      }
      
      private function onPageChangaHandler(param1:PageNavigatorEvent) : void
      {
         var _loc2_:EmblemItem = null;
         var _loc3_:int = 0;
         this.buyBtn.enabled = false;
         this.setDefaultBtn.enabled = false;
         this.scoreTF.htmlText = "";
         var _loc4_:int = (this.pageNavigator.currentPage - 1) * 14;
         while(_loc4_ < this.pageNavigator.currentPage * 14)
         {
            _loc2_ = this.scoreEmblemList[_loc3_];
            if(_loc2_ == this.selectItem)
            {
               this.selectItem = null;
               _loc2_.selected = false;
            }
            if(this.xmlListscore[_loc4_] != null)
            {
               _loc2_.visible = true;
               _loc2_.setEmblemInfo(this.xmlListscore[_loc4_].@id,UrlManager.getEmblemUrl(this.xmlListscore[_loc4_].@id),"",0,int(this.xmlListscore[_loc4_].@score),this.xmlListscore[_loc4_].@emname);
            }
            else
            {
               _loc2_.visible = false;
            }
            _loc2_.isLock = true;
            _loc3_ += 1;
            _loc4_ += 1;
         }
      }
      
      public function setUnionLevelEmblem(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:EmblemItem = null;
         var _loc4_:int = int(this.lvlEmblemList.length);
         this._reward_point = param3;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this.lvlEmblemList[_loc6_] as EmblemItem;
            if(_loc5_._lvl > param1)
            {
               _loc5_.setTextColorFilter([FilterLib.enbaleFilter]);
            }
            _loc6_ += 1;
         }
         this.setDefault(param2);
         if(this.selectItem != null)
         {
            this.selectItem.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      public function setUnionScore(param1:Array) : void
      {
         var _loc3_:EmblemItem = null;
         var _loc5_:int = 0;
         var _loc2_:int = int(this.scoreEmblemList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = this.scoreEmblemList[_loc4_] as EmblemItem;
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               if(param1[_loc5_] == _loc3_._id)
               {
                  _loc3_.isLock = false;
               }
               _loc5_ += 1;
            }
            _loc4_ += 1;
         }
      }
      
      private function OKFun() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.UNION_BUY_EMBLEM,this.selectItem._id);
      }
      
      private function setDefault(param1:int) : void
      {
         var _loc3_:EmblemItem = null;
         var _loc2_:Array = this.scoreEmblemList.concat(this.lvlEmblemList);
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_._id == param1)
            {
               _loc3_.isDefault = true;
               this.buyBtn.enabled = false;
               this.setDefaultBtn.enabled = false;
            }
            else
            {
               _loc3_.isDefault = false;
            }
         }
      }
   }
}

