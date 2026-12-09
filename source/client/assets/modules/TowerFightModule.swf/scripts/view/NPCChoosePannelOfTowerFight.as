package view
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import gameData.NPCHeroData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   import util.Globalization;
   import util.PageControlerTemplete;
   import view.mc.NPCPersonSlot;
   
   public class NPCChoosePannelOfTowerFight extends ScaleWindow
   {
      
      public static const NAME:String = "NPCChoosePannel";
      
      private var container:UIBox;
      
      private var left:Button;
      
      private var right:Button;
      
      public var refreshBtn:Button;
      
      private var backSkin:UISkin;
      
      private var pageInfo:Label;
      
      private var allData:Array;
      
      private var controler:PageControlerTemplete;
      
      private var pageItem:Vector.<NPCPersonSlot>;
      
      public var layerName:Label;
      
      public var line1:Label;
      
      public var allowClose:Boolean;
      
      public var text:Label;
      
      public var effectMc:MovieClip;
      
      public function NPCChoosePannelOfTowerFight()
      {
         super(UIManager.getUISkin("win_guide"));
         this.setSize(463,146);
         allowDrag = false;
         this.effectMc = AssetManager.getMc("rightTip");
         this.effectMc.x = 641;
         this.effectMc.y = 57;
         this.effectMc.rightGuide.putTxt.text = Globalization.getString("towerfight.65");
         addChild(this.effectMc);
         this.backSkin = UIManager.getUISkin("text_bg_11");
         this.backSkin.y = 31 - 4;
         this.backSkin.x = 7;
         this.backSkin.width = 448 + 4;
         this.backSkin.height = 72 + 12;
         this.addChild(this.backSkin);
         this.left = new Button("",null,16,UIManager.getMultiUISkin("btn_left_soultansfer"));
         this.left.y = 36 - 2;
         this.left.x = 10;
         this.addChild(this.left);
         this.right = new Button("",null,16,UIManager.getMultiUISkin("btn_right_soultansfer"));
         this.right.y = 36 - 2;
         this.addChild(this.right);
         this.right.x = 437;
         this.refreshBtn = new Button(Globalization.getString("towerfight.62"),null,80);
         this.addChild(this.refreshBtn);
         this.refreshBtn.x = 170 + 5;
         this.refreshBtn.y = 110;
         this.container = new UIBox();
         this.addChild(this.container);
         this.container.styleToLine(5);
         this.container.x = 50;
         this.container.y = 38 - 3 - 2;
         this.pageItem = new Vector.<NPCPersonSlot>();
         var _loc1_:int = 0;
         while(_loc1_ < 5)
         {
            this.pageItem.push(new NPCPersonSlot());
            this.container.addChild(this.pageItem[_loc1_]);
            this.pageItem[_loc1_].addEventListener("startDrag",this.onEvt);
            this.pageItem[_loc1_].addEventListener("stopDrag",this.onEvt);
            _loc1_++;
         }
         this.text = new Label(Globalization.getString("towerfight.63"),TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         this.text.x = 175;
         this.text.y = 4;
         addChild(this.text);
         this.layerName = new Label("",TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         this.layerName.x = this.text.x + this.text.width;
         this.layerName.y = this.text.y;
         addChild(this.layerName);
         this.line1 = new Label(Globalization.getString("towerfight.64"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.addChild(this.line1);
         this.line1.x = 25;
         this.line1.y = 120;
      }
      
      override public function close() : void
      {
         if(this.closeHander != null)
         {
            this.closeHander();
            this.closeHander = null;
         }
         super.close();
      }
      
      private function onEvt(param1:Event) : void
      {
         this.dispatchEvent(param1);
      }
      
      public function refreshUI() : void
      {
         this.controler.refreshCurrentPageItem();
      }
      
      public function refresh(param1:Vector.<NPCHeroData>) : void
      {
         this.allData = [];
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.allData.push(param1[_loc2_]);
            _loc2_++;
         }
         if(this.controler == null)
         {
            this.controler = new PageControlerTemplete();
         }
         this.controler.ini(this.left,this.right,this.pageInfo,this.allData,5,this.onRefresh);
         this.container.refresh();
      }
      
      private function onRefresh(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < 5)
         {
            if(param1[_loc2_])
            {
               this.pageItem[_loc2_].addEventListener(MouseEvent.CLICK,this.onClick);
               this.pageItem[_loc2_].visible = true;
               this.pageItem[_loc2_].clearInfo();
               this.pageItem[_loc2_].setItem(param1[_loc2_].npcHero,true,false);
               if(param1[_loc2_].selected)
               {
                  this.pageItem[_loc2_].showSelectedIcon();
               }
               else
               {
                  this.pageItem[_loc2_].hideSelectedIcon();
               }
            }
            else
            {
               this.pageItem[_loc2_].clearInfo();
               this.pageItem[_loc2_].removeEventListener(MouseEvent.CLICK,this.onClick);
            }
            _loc2_++;
         }
         this.container.refresh();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:DataEvent = null;
         param1.stopImmediatePropagation();
         var _loc2_:NPCPersonSlot = param1.currentTarget as NPCPersonSlot;
         if(_loc2_)
         {
            _loc3_ = new DataEvent("showBossInfo");
            _loc3_.data = _loc2_.hero.htid.toString();
            this.dispatchEvent(_loc3_);
         }
      }
      
      public function clear() : void
      {
      }
      
      private function onLeftClick(param1:MouseEvent) : void
      {
      }
      
      private function onRightClick(param1:MouseEvent) : void
      {
      }
   }
}

