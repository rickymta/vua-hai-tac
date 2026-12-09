package collections.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class CollectionPane extends UISprite
   {
      
      protected var xmlList:XMLList;
      
      private var btn_page:PageNavigator;
      
      private var container:UISprite;
      
      private var slotUIClaz:Class;
      
      private var activationClaz:Class;
      
      private var h:Number = 0;
      
      private var currentTeamAttributesScrollPane:ScrollPane;
      
      private var nextLevelScrollPane:ScrollPane;
      
      private var currentTeamAttributes:ListView;
      
      private var nextLevelAttribute:ListView;
      
      private var totalAttributes:TotalAttributesUI;
      
      private var levelLbl:Label;
      
      private var serverData:Object;
      
      private var selectedTeam:TeamUI;
      
      public function CollectionPane(slotUIClaz:Class, activationClaz:Class, xmlList:XMLList)
      {
         super();
         this.container = new UISprite();
         this.addChild(this.container);
         this.xmlList = xmlList;
         this.slotUIClaz = slotUIClaz;
         this.activationClaz = activationClaz;
         this.currentTeamAttributesScrollPane = new ScrollPane(200,131);
         this.currentTeamAttributesScrollPane.x = 250;
         this.currentTeamAttributesScrollPane.y = 380;
         addChild(this.currentTeamAttributesScrollPane);
         this.currentTeamAttributes = new ListView();
         this.currentTeamAttributesScrollPane.addToPane(this.currentTeamAttributes);
         this.nextLevelScrollPane = new ScrollPane(202,50);
         this.nextLevelScrollPane.x = 250;
         this.nextLevelScrollPane.y = 542;
         addChild(this.nextLevelScrollPane);
         this.nextLevelAttribute = new ListView();
         this.nextLevelScrollPane.addToPane(this.nextLevelAttribute);
         this.totalAttributes = new TotalAttributesUI();
         this.totalAttributes.x = 465;
         this.totalAttributes.y = 380;
         addChild(this.totalAttributes);
         this.levelLbl = new Label("",TextFormatLib.format_0xff0000_12px);
         this.levelLbl.x = 381;
         this.levelLbl.y = 591;
         this.addChild(this.levelLbl);
         this.btn_page = new PageNavigator();
         this.btn_page.init(1,Math.ceil(xmlList.length() / 5));
         this.btn_page.x = 550;
         this.btn_page.y = 316;
         this.btn_page.visible = true;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      public static function createStatisticInfo(cfg:String, title:String, filter:Array, headerFormat:TextFormat, textFormat:TextFormat, level:int = 1) : UISprite
      {
         var affix:IAffix = null;
         var stastContainer:UISprite = new UISprite();
         var h:int = 0;
         var propCfg:Array = cfg.split(",");
         var propSize:int = int(propCfg.length);
         var i:int = 0;
         var affixArr:Array = [];
         var rs:String = "";
         while(i < propSize)
         {
            affixArr = propCfg[i].split("|");
            if(filter.indexOf(int(affixArr[0])) == -1)
            {
               i++;
            }
            else
            {
               affix = AffixManager.creatAffix(affixArr[0],affixArr[1] * level);
               rs += "" + affix.print1() + "\n";
               i++;
            }
         }
         if(rs == "")
         {
            return null;
         }
         h += addItem(stastContainer,title,0,h,headerFormat).textHeight + 2;
         addItem(stastContainer,rs,0,h,textFormat);
         return stastContainer;
      }
      
      private static function addItem(container:UISprite, text:String, x:int, y:int, format:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         format.leading = param7;
         var _loc11_:Label = new Label("",format,[]);
         format.leading = 0;
         if(Boolean(param5))
         {
            _loc11_.textColor = param5;
         }
         _loc11_.multiline = param6;
         _loc11_.wordWrap = param6;
         _loc11_.selectable = false;
         _loc11_.width = param9 - 5;
         _loc11_.htmlText = text;
         container.addChild(_loc11_);
         _loc11_.x = x;
         _loc11_.y = y;
         _loc11_.height = _loc11_.textHeight;
         return _loc11_;
      }
      
      public function setData(data:Object) : void
      {
         this.serverData = data;
         this.changePageHandler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,this.btn_page.currentPage));
         this.updateTotalAttribute();
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var team:TeamUI = null;
         if(!this.serverData)
         {
            return;
         }
         this.container.clearAllChild(this.container);
         var _loc2_:uint = (param1.currentPage - 1) * 5;
         var _loc3_:int = param1.currentPage * 5;
         _loc3_ = _loc3_ >= this.xmlList.length() ? this.xmlList.length() : _loc3_;
         for(var i:int = int(_loc2_); i < _loc3_; i++)
         {
            team = new TeamUI(this.slotUIClaz,this.activationClaz,this.xmlList[i]);
            team.x = 245 + 144 * (i % 5);
            team.y = 82;
            team.refresh(this.serverData[this.xmlList[i].@id]);
            this.container.addChild(team);
            team.addEventListener(MouseEvent.CLICK,this.onTeamClick);
         }
      }
      
      private function onTeamClick(event:MouseEvent) : void
      {
         if(Boolean(this.selectedTeam))
         {
            this.selectedTeam.select(false);
         }
         this.selectedTeam = event.currentTarget as TeamUI;
         this.selectedTeam.select(true);
         this.refreshTeamAttributes();
      }
      
      private function updateCurrentTeamAttribute(data:XML) : void
      {
         this.currentTeamAttributes.clearAllChild(this.currentTeamAttributes);
         var sp:UISprite = null;
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("collections.109"),AffixManager.TANG_CHI_SO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("infoMc.42"),AffixManager.TANG_THIEN_PHU,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("collections.111"),AffixManager.TANG_CHI_SO_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("collections.112"),AffixManager.TANG_NGUYEN_TO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("infoMc.41"),AffixManager.TANG_THUOC_TINH,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("collections.110"),AffixManager.TANG_THUOC_TINH_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         sp = createStatisticInfo(data.@properties_active,Globalization.getString("collections.113"),AffixManager.TANG_HIEU_UNG,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.currentTeamAttributes.add(sp);
         }
         this.currentTeamAttributesScrollPane.scrollTo(0);
      }
      
      private function updateNextLevelAttribute(data:XML, level:int) : void
      {
         this.nextLevelAttribute.clearAllChild(this.nextLevelAttribute);
         var sp:UISprite = null;
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("collections.109"),AffixManager.TANG_CHI_SO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("infoMc.42"),AffixManager.TANG_THIEN_PHU,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("collections.111"),AffixManager.TANG_CHI_SO_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("collections.112"),AffixManager.TANG_NGUYEN_TO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("infoMc.41"),AffixManager.TANG_THUOC_TINH,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("collections.110"),AffixManager.TANG_THUOC_TINH_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         sp = createStatisticInfo(data.@properties_up,Globalization.getString("collections.113"),AffixManager.TANG_HIEU_UNG,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold,level);
         if(Boolean(sp))
         {
            this.nextLevelAttribute.add(sp);
         }
         this.nextLevelScrollPane.scrollTo(0);
      }
      
      private function buildHavingList(serverData:Object, xmlList:XMLList, dict:Object) : *
      {
         var collection:XML = null;
         var attrs:Array = null;
         var list:Array = [];
         for(var i:int = 0; i < xmlList.length(); i++)
         {
            collection = xmlList[i];
            if(serverData[collection.@id].active > 0)
            {
               list = list.concat(collection.@properties_active.split(","));
            }
         }
         for(i = 0; i < list.length; i++)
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
      }
      
      public function updateTotalAttribute() : void
      {
         if(!this.serverData)
         {
            return;
         }
         var props:String = MainData.getInstance().collectionsData.collectionModel.activatedProps;
         var sp:UISprite = null;
         this.totalAttributes.clear();
         sp = createStatisticInfo(props,Globalization.getString("collections.109"),AffixManager.TANG_CHI_SO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangChiSo.addChild(sp);
         }
         sp = createStatisticInfo(props,Globalization.getString("infoMc.42"),AffixManager.TANG_THIEN_PHU,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangThienPhu.addChild(sp);
         }
         sp = createStatisticInfo(props,Globalization.getString("collections.111"),AffixManager.TANG_CHI_SO_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangChiSoPhanTram.addChild(sp);
         }
         sp = createStatisticInfo(props,Globalization.getString("collections.112"),AffixManager.TANG_NGUYEN_TO,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangNguyenTo.addChild(sp);
         }
         sp = createStatisticInfo(props,Globalization.getString("infoMc.41"),AffixManager.TANG_THUOC_TINH,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangThuocTinh.addChild(sp);
         }
         sp = createStatisticInfo(props,Globalization.getString("collections.110"),AffixManager.TANG_THUOC_TINH_PHAN_TRAM,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangThuocTinhPhanTram.addChild(sp);
         }
         sp = createStatisticInfo(props,Globalization.getString("collections.113"),AffixManager.TANG_HIEU_UNG,TextFormatLib.format_0xFFF5CE_12px,TextFormatLib.format_0x00FF00_16px_bold);
         if(Boolean(sp))
         {
            this.totalAttributes.tangHieuUng.addChild(sp);
         }
      }
      
      public function updateActivation(collectionId:int) : void
      {
         for(var i:int = 0; i < this.container.numChildren; i++)
         {
            if(TeamUI(this.container.getChildAt(i)).collectionId == collectionId)
            {
               TeamUI(this.container.getChildAt(i)).activate();
               break;
            }
         }
         this.updateTotalAttribute();
      }
      
      public function refreshTeamAttributes() : void
      {
         this.updateTotalAttribute();
         this.updateCurrentTeamAttribute(this.selectedTeam.data);
         this.updateNextLevelAttribute(this.selectedTeam.data,parseInt(this.selectedTeam.getLevel()));
         this.levelLbl.text = this.selectedTeam.getLevel();
      }
   }
}

