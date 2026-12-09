package cruise.view.mc
{
   import cruise.manager.CruiseManager;
   import cruise.view.mc.component.DirectionPane;
   import cruise.view.mc.component.EffectPane;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DirectionSetWin extends PopUpWindow
   {
      
      public static const NAME:String = "cruise.view.mc.DirectionSetWin";
      
      private var _islandTab:TabPane;
      
      private var _directionPane:DirectionPane;
      
      private var _effectPane:EffectPane;
      
      private var _saveBtn:Button;
      
      private var _tabNum:int;
      
      private var _islandIndex:int;
      
      public function DirectionSetWin()
      {
         super(353,298);
         this.setTitleImageData(UIManager.getUISkin("cruiseDirSet").bitmapData);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var hasValue:Boolean;
         var commonProxy:CommonProxy;
         var saveConfig:Array;
         var newSaveConfig:Array;
         var ramifyNameArr:Array;
         var ramifyIds:Array;
         var nodeId:int = 0;
         var bg:UISkin = null;
         var nodeInfo:String = null;
         var nodeXML:XML = null;
         var tabBg:UISkin = UIManager.getUISkin("tab_bg");
         tabBg.width = 320;
         pane.addChild(tabBg);
         hasValue = false;
         commonProxy = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         saveConfig = commonProxy.userConfigDic[CruiseManager.CHOOSE_DIRECTION_CONFIG];
         newSaveConfig = [];
         if(saveConfig != null && saveConfig.length != 0)
         {
            hasValue = true;
            for each(nodeInfo in saveConfig)
            {
               newSaveConfig.push(nodeInfo);
            }
         }
         ramifyNameArr = [];
         ramifyIds = CruiseManager.ramifyIsland();
         for each(nodeId in ramifyIds)
         {
            nodeXML = XmlManager.getXml("cruiseMap").children().(@id == nodeId)[0];
            ramifyNameArr.push(nodeXML.@name);
            if(!hasValue)
            {
               newSaveConfig.push("0,-1");
            }
         }
         ramifyNameArr.push(Globalization.getString("mystreySail.26"));
         this._tabNum = ramifyNameArr.length;
         this._islandTab = new TabPane(ramifyNameArr,0,80);
         this._islandTab.x = 10;
         this._islandTab.y = 17;
         pane.addChild(this._islandTab);
         this._islandTab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
         bg = UIManager.getUISkin("pane_bg_light");
         bg.x = 8;
         bg.y = 17;
         bg.setSize(330,186);
         pane.addChild(bg);
         this._directionPane = new DirectionPane(saveConfig,newSaveConfig,ramifyIds);
         pane.addChild(this._directionPane);
         this._directionPane.visible = false;
         this._effectPane = new EffectPane();
         pane.addChild(this._effectPane);
         this._effectPane.visible = false;
         this._saveBtn = new Button(Globalization.getString("explore.52"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this._saveBtn.x = 136;
         this._saveBtn.y = 226;
         pane.addChild(this._saveBtn);
         this._saveBtn.setTextOffset(0,-1);
         this._saveBtn.addEventListener(MouseEvent.CLICK,this.onSaveHandler);
         this.onTabChange(null);
      }
      
      private function get nodeIdByTabIndex() : int
      {
         return this._directionPane.rafimyIdArr[this._islandIndex];
      }
      
      private function onTabChange(param1:Event) : void
      {
         if(this.isEffectTab)
         {
            this._directionPane.visible = false;
            this._effectPane.visible = true;
            this._effectPane.updateData(CruiseManager.isOpenCruiseEffect);
         }
         else
         {
            this._effectPane.visible = false;
            this._directionPane.visible = true;
            this._islandIndex = this._islandTab.selectedIndex;
            this._directionPane.updateData(this._islandIndex);
         }
      }
      
      private function onSaveHandler(param1:MouseEvent) : void
      {
         if(this.isEffectTab)
         {
            this.saveEffectConfig();
         }
         else
         {
            this.saveDirectionConfig();
         }
      }
      
      private function get isEffectTab() : Boolean
      {
         return this._islandTab.selectedIndex + 1 == this._tabNum;
      }
      
      private function saveDirectionConfig() : void
      {
         var nodeInfo:String = null;
         var nodeArr:Array = null;
         var nodeXML:XML = null;
         for each(nodeInfo in this._directionPane.newSaveArr)
         {
            nodeArr = nodeInfo.split(",");
            if(int(nodeArr[0]) == 1 && int(nodeArr[1]) == -1)
            {
               nodeXML = XmlManager.getXml("cruiseMap").children().(@id == nodeIdByTabIndex)[0];
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("mystreySail.24"),nodeXML.@name),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         AppFacade.instance.sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":CruiseManager.CHOOSE_DIRECTION_CONFIG,
            "value":this._directionPane.newSaveArr
         });
      }
      
      private function saveEffectConfig() : void
      {
         var _loc1_:Boolean = Boolean(this._effectPane.efOpenBtn.isCheck);
         AppFacade.instance.sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":CruiseManager.CHOOSE_EFFECT_CONFIG,
            "value":_loc1_
         });
      }
   }
}

