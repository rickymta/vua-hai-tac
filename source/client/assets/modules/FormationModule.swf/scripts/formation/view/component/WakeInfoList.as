package formation.view.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   import util.createLabel;
   import util.openModule;
   
   public class WakeInfoList extends UISprite
   {
      
      private var pane:ScrollPane;
      
      private var container:Sprite;
      
      private var btn_fresh:Button;
      
      private var showItems:Array;
      
      private var curH:int;
      
      public function WakeInfoList()
      {
         super();
         createLabel(Globalization.getString("formation.35"),0,0,260,this,"center");
         this.pane = new ScrollPane(255,360);
         this.pane.y = 30;
         addChild(this.pane);
         this.container = new Sprite();
         this.pane.addToPane(this.container);
         this.btn_fresh = new Button(Globalization.getString("fresh.3"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_fresh.setTextOffset(0,-1);
         this.btn_fresh.x = 80;
         this.btn_fresh.y = 398;
         addChild(this.btn_fresh);
         this.btn_fresh.addEventListener(MouseEvent.CLICK,this.openFreshHandler);
         this.showItems = [];
      }
      
      private function openFreshHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.FormationBlackSmithWindow);
      }
      
      public function setData(param1:Array, param2:Array, param3:int) : void
      {
         var _loc7_:WakeInfoPerStep = null;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = int(this.showItems.length);
         var _loc6_:int = this.showItems.length - 1;
         if(_loc6_ >= 0)
         {
            if(param1[_loc6_] > param3)
            {
               return;
            }
            this.showItems[_loc6_].updateState(true);
            _loc6_++;
         }
         if(_loc6_ == -1)
         {
            _loc6_ = 0;
         }
         while(_loc6_ < _loc4_)
         {
            _loc7_ = new WakeInfoPerStep(param1[_loc6_],param2[_loc6_].split("|"));
            _loc7_.y = this.curH;
            this.curH += 90;
            this.container.addChild(_loc7_);
            this.showItems.push(_loc7_);
            if(param1[_loc6_] > param3)
            {
               _loc7_.updateState(false);
               break;
            }
            _loc7_.updateState(true);
            _loc6_++;
         }
      }
   }
}

import flash.display.Sprite;
import game.manager.UIManager;
import game.manager.XmlManager;
import game.xmlParsers.affix.AffixManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;
import mx.utils.StringUtil;
import util.Globalization;
import util.createLabel;

class WakeInfoPerStep extends Sprite
{
   
   public var txt_property1:Label;
   
   public var txt_property2:Label;
   
   public var wake_mc:Label;
   
   private var bg_red:UISkin;
   
   private var bg_blue:UISkin;
   
   public function WakeInfoPerStep(param1:int, param2:Array)
   {
      var _loc5_:XML = null;
      super();
      this.bg_red = UIManager.getUISkin("bg_hero_red");
      this.bg_red.setSize(236,82);
      this.bg_blue = UIManager.getUISkin("bg_hero_blue");
      this.bg_blue.setSize(236,82);
      var _loc3_:Label = createLabel(StringUtil.substitute(Globalization.getString("formation.27"),param1),2,0,0,this);
      this.txt_property1 = createLabel("",10,20,140,this,"left",null,null,true,true);
      this.txt_property2 = createLabel("",120,20,140,this,"left",null,null,true,true);
      var _loc4_:int = int(param2.length);
      var _loc6_:int = 0;
      while(_loc6_ < _loc4_)
      {
         _loc5_ = XmlManager.formationCachet[int(param2[_loc6_])];
         if(_loc6_ % 2 == 0)
         {
            this.txt_property1.htmlText += AffixManager.creatAffix(_loc5_.@affixID,_loc5_.@affixValue).print();
         }
         else
         {
            this.txt_property2.htmlText += AffixManager.creatAffix(_loc5_.@affixID,_loc5_.@affixValue).print();
         }
         _loc6_++;
      }
      this.wake_mc = createLabel(Globalization.getString("formation.30"),4 + _loc3_.textWidth,0,0,null,"left",TextFormatLib.format_0x00FF00_12px);
   }
   
   public function updateState(param1:Boolean) : void
   {
      if(param1)
      {
         this.wake_mc.parent || addChild(this.wake_mc);
         this.bg_red.parent || addChildAt(this.bg_red,0);
         this.bg_blue.parent && removeChild(this.bg_blue);
         this.txt_property1.textColor = 43263;
         this.txt_property2.textColor = 43263;
      }
      else
      {
         this.bg_blue.parent || addChildAt(this.bg_blue,0);
         this.txt_property1.textColor = 16774606;
         this.txt_property2.textColor = 16774606;
      }
   }
}
