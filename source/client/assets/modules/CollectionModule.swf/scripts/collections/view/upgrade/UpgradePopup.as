package collections.view.upgrade
{
   import collections.mediator.UpgradeMediator;
   import collections.proxy.CollectionProxy;
   import collections.view.CollectionPane;
   import collections.view.ListView;
   import collections.view.SlotUI;
   import collections.view.activation.*;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.affix.AffixManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class UpgradePopup extends PopUpWindow
   {
      
      public static const NAME:String = "collections.UpgradePopup";
      
      public var beriPriceLbl:Label;
      
      public var chienTichPriceLbl:Label;
      
      public var needItemLbl:Label;
      
      public var levelLbl:Label;
      
      public var levelDescLbl:Label;
      
      public var levelProgressLbl:Label;
      
      public var beriBtn:Button;
      
      public var chienTichBtn:Button;
      
      public var itemBtn:Button;
      
      public var slotContainer:UISprite;
      
      private var currentLevelScrollPane:ScrollPane;
      
      private var currentLevelUI:ListView;
      
      private var nextLevelScrollPane:ScrollPane;
      
      private var nextLevelUI:ListView;
      
      private var levelProgress:ProgressBar;
      
      private var collectionId:int;
      
      private var data:XML;
      
      public function UpgradePopup()
      {
         super(370,419);
         setTitleImageData(UIManager.getUISkin("collection.upgradeTitle").bitmapData,6);
         var bg:UISkin = UIManager.getUISkin("group_bg");
         bg.width = 336;
         bg.height = 315;
         bg.x = 18;
         bg.y = 37;
         this.addChild(bg);
         bg = UIManager.getUISkin("slot_bg");
         bg.width = 318;
         bg.height = 168;
         bg.x = 30;
         bg.y = 127;
         this.addChild(bg);
         bg = UIManager.getUISkin("pane_bg");
         bg.width = 140;
         bg.height = 157;
         bg.x = 33;
         bg.y = 131;
         this.addChild(bg);
         bg = UIManager.getUISkin("pane_bg");
         bg.width = 140;
         bg.height = 157;
         bg.x = 201;
         bg.y = 131;
         this.addChild(bg);
         var comp:UISkin = UIManager.getUISkin("collection.arrow");
         comp.x = 173;
         comp.y = 183;
         addChild(comp);
         comp = UIManager.getUISkin("collection.capHienTai");
         comp.x = 68;
         comp.y = 134;
         addChild(comp);
         comp = UIManager.getUISkin("collection.capSau");
         comp.x = 246;
         comp.y = 134;
         addChild(comp);
         comp = UIManager.getUISkin("collection.activatedLbl");
         comp.x = 145;
         comp.y = 106;
         addChild(comp);
         this.beriPriceLbl = new Label(Globalization.getString("collections.15"),TextFormatLib.format_yellow_12px_center);
         this.beriPriceLbl.x = 53;
         this.beriPriceLbl.y = 357;
         addChild(this.beriPriceLbl);
         this.chienTichPriceLbl = new Label(Globalization.getString("collections.15"),TextFormatLib.format_yellow_12px_center);
         this.chienTichPriceLbl.x = 164;
         this.chienTichPriceLbl.y = 357;
         addChild(this.chienTichPriceLbl);
         this.needItemLbl = new Label(Globalization.getString("collections.16"),TextFormatLib.format_yellow_12px_center);
         this.needItemLbl.x = 263;
         this.needItemLbl.y = 357;
         addChild(this.needItemLbl);
         this.beriBtn = new Button(Globalization.getString("collections.12"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.beriBtn.x = 41;
         this.beriBtn.y = 377;
         this.addChild(this.beriBtn);
         this.beriBtn.addEventListener(MouseEvent.CLICK,this.onActivateBeri);
         this.chienTichBtn = new Button(Globalization.getString("collections.13"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.chienTichBtn.x = 149;
         this.chienTichBtn.y = 377;
         this.addChild(this.chienTichBtn);
         this.chienTichBtn.addEventListener(MouseEvent.CLICK,this.onActivateChienTich);
         this.itemBtn = new Button(Globalization.getString("collections.14"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.itemBtn.x = 254;
         this.itemBtn.y = 377;
         this.addChild(this.itemBtn);
         this.itemBtn.addEventListener(MouseEvent.CLICK,this.onActivateItem);
         this.slotContainer = new UISprite();
         this.slotContainer.x = 123;
         this.slotContainer.y = 50;
         addChild(this.slotContainer);
         this.nextLevelScrollPane = new ScrollPane(132,131);
         this.nextLevelScrollPane.x = 204;
         this.nextLevelScrollPane.y = 152;
         addChild(this.nextLevelScrollPane);
         this.nextLevelUI = new ListView();
         this.nextLevelScrollPane.addToPane(this.nextLevelUI);
         this.currentLevelScrollPane = new ScrollPane(132,131);
         this.currentLevelScrollPane.x = 36;
         this.currentLevelScrollPane.y = 152;
         addChild(this.currentLevelScrollPane);
         this.currentLevelUI = new ListView();
         this.currentLevelScrollPane.addToPane(this.currentLevelUI);
         this.levelProgress = new ProgressBar(UIManager.getUISkin("pro_green"),UIManager.getUISkin("pro_gray"),259);
         this.levelProgress.x = 80;
         this.levelProgress.y = 300;
         addChild(this.levelProgress);
         this.levelProgressLbl = createLabel("",180,294,146,this,"center",TextFormatLib.format_0x00FF00_11px);
         this.levelLbl = new Label(Globalization.getString("collections.17"),TextFormatLib.format_yellow_12px_center);
         this.levelLbl.x = 33;
         this.levelLbl.y = 295;
         addChild(this.levelLbl);
         this.levelDescLbl = new Label(Globalization.getString("collections.18"),TextFormatLib.format_yellow_12px_center);
         this.levelDescLbl.x = 104;
         this.levelDescLbl.y = 311;
         addChild(this.levelDescLbl);
         AppFacade.instance.registerMediator(new UpgradeMediator(this));
      }
      
      private function onActivateBeri(event:MouseEvent) : void
      {
         var proxy:CollectionProxy = AppFacade.instance.retrieveProxy(CollectionProxy.NAME) as CollectionProxy;
         proxy.upgrade(this.collectionId,1);
      }
      
      private function onActivateChienTich(event:MouseEvent) : void
      {
         var proxy:CollectionProxy = AppFacade.instance.retrieveProxy(CollectionProxy.NAME) as CollectionProxy;
         proxy.upgrade(this.collectionId,2);
      }
      
      private function onActivateItem(event:MouseEvent) : void
      {
         var proxy:CollectionProxy = AppFacade.instance.retrieveProxy(CollectionProxy.NAME) as CollectionProxy;
         proxy.upgrade(this.collectionId,3);
      }
      
      public function refresh(serverData:Object) : *
      {
         var itemCfg:Array = null;
         var item:IBasicInterface = null;
         var currentItemNum:int = 0;
         var level:int = int(serverData.level);
         this.updateCurrentTeamAttribute(this.currentLevelUI,this.data,level);
         this.updateCurrentTeamAttribute(this.nextLevelUI,this.data,level + 1);
         this.currentLevelScrollPane.scrollTo(0);
         this.nextLevelScrollPane.scrollTo(0);
         this.beriBtn.enabled = MainData.getInstance().userData.belly_num >= this.data.@belly_upgrade;
         this.chienTichBtn.enabled = MainData.getInstance().userData.experience_num >= this.data.@experience_upgrade;
         this.beriPriceLbl.text = StringUtil.substitute(Globalization.getString("collections.15"),this.data.@belly_upgrade);
         this.beriPriceLbl.x = this.beriBtn.x + this.beriBtn.width / 2 - this.beriPriceLbl.width / 2;
         this.chienTichPriceLbl.text = StringUtil.substitute(Globalization.getString("collections.15"),this.data.@experience_upgrade);
         this.chienTichPriceLbl.x = this.chienTichBtn.x + this.chienTichBtn.width / 2 - this.chienTichPriceLbl.width / 2;
         if(this.data.@item_upgrade != "")
         {
            itemCfg = this.data.@item_upgrade.split("|");
            item = ItemManager.getInstance().getItemTemplate(itemCfg[0]);
            currentItemNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(itemCfg[0]));
            this.needItemLbl.text = StringUtil.substitute(Globalization.getString("collections.16"),item.name,currentItemNum,itemCfg[1]);
            this.needItemLbl.x = this.itemBtn.x + this.itemBtn.width / 2 - this.needItemLbl.width / 2;
            this.itemBtn.enabled = currentItemNum >= itemCfg[1];
         }
         else
         {
            this.itemBtn.enabled = false;
         }
         var currentExp:int = int(serverData.exp);
         var totalExp:int = int(serverData.expToLevelUp);
         this.levelLbl.text = StringUtil.substitute(Globalization.getString("collections.17"),level);
         this.levelDescLbl.text = StringUtil.substitute(Globalization.getString("collections.18"),this.data.@exp_upgrade);
         this.levelProgressLbl.text = StringUtil.substitute(Globalization.getString("collections.19"),currentExp,totalExp);
         this.levelProgressLbl.x = this.levelProgress.x + this.levelProgress.width / 2 - this.levelProgressLbl.width / 2;
         this.levelProgress.updateProgressByVal(currentExp,totalExp,true);
      }
      
      public function setData(clazz:Class, data:XML, serverData:Object) : *
      {
         this.data = data;
         this.initSlots(data.@collection.split(","),clazz);
         this.collectionId = data.@id;
         this.refresh(serverData);
      }
      
      private function initSlots(ids:Array, slotClaz:Class) : void
      {
         var s:SlotUI = null;
         this.slotContainer.clearAllChild(this.slotContainer);
         for(var i:int = 0; i < ids.length; i++)
         {
            s = new slotClaz();
            this.slotContainer.addChild(s);
            s.setData(ids[i]);
            s.x = i * 70;
            s.y = 0;
         }
         this.slotContainer.x = this.width / 2 - this.slotContainer.width / 2;
      }
      
      private function updateCurrentTeamAttribute(listView:ListView, data:XML, level:int) : void
      {
         listView.clearAllChild(listView);
         var sp:UISprite = null;
         var attbuteCfg:String = this.getAttributeString(data.@properties_active,data.@properties_up,level);
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("collections.109"),AffixManager.TANG_CHI_SO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("infoMc.42"),AffixManager.TANG_THIEN_PHU,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("collections.111"),AffixManager.TANG_CHI_SO_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("collections.112"),AffixManager.TANG_NGUYEN_TO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("infoMc.41"),AffixManager.TANG_THUOC_TINH,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("collections.110"),AffixManager.TANG_THUOC_TINH_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
         sp = CollectionPane.createStatisticInfo(attbuteCfg,Globalization.getString("collections.113"),AffixManager.TANG_HIEU_UNG,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            listView.add(sp);
         }
      }
      
      private function getAttributeString(base:String, increment:String, level:int) : String
      {
         var key:* = undefined;
         var props:String = null;
         var attrs:Array = null;
         var list:Array = base.split(",");
         var dict:Object = {};
         for(var i:int = 0; i < list.length; i++)
         {
            attrs = list[i].split("|");
            if(Boolean(dict[attrs[0]]))
            {
               dict[attrs[0]] += parseInt(attrs[1]);
            }
            else
            {
               dict[attrs[0]] = parseInt(attrs[1]);
            }
         }
         list = increment.split(",");
         for(i = 0; i < list.length; i++)
         {
            attrs = list[i].split("|");
            if(Boolean(dict[attrs[0]]))
            {
               dict[attrs[0]] += parseInt(attrs[1]) * level;
            }
         }
         list = [];
         for(key in dict)
         {
            list.push(key + "|" + dict[key]);
         }
         return list.join(",");
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(UpgradeMediator.NAME);
      }
   }
}

