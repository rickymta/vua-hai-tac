package pushtowerfight.view.formation
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.Environment;
   import game.data.MainData;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.module.ModuleName;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.openModule;
   
   public class RaidersPaneOfTowerFight extends UISprite
   {
      
      public static const SOUTH_TYPE:int = 1;
      
      public static const WEST_TYPE:int = 2;
      
      public static const NORTH_TYPE:int = 3;
      
      public static const FIRST_TYPE:int = 4;
      
      public static const BEST_TYPE:int = 5;
      
      public static const PLAY_BATTLE_RECORD:String = "PLAY_BATTLE_RECORD";
      
      private var paneMC:RaidersPaneMCOfTowerFight;
      
      private var selectedUser:String = "";
      
      private var link:TextEvent;
      
      public function RaidersPaneOfTowerFight()
      {
         super();
         this.paneMC = new RaidersPaneMCOfTowerFight();
         addChild(this.paneMC);
      }
      
      private function setGroupData(param1:Array, param2:Array, param3:Array, param4:Array) : void
      {
         this.setInfo(this.paneMC.southAreas,param1,SOUTH_TYPE);
         this.setInfo(this.paneMC.westAreas,param2,WEST_TYPE);
         this.setInfo(this.paneMC.northAreas,param3,NORTH_TYPE);
         this.setInfo(this.paneMC.bestAreas,param4,BEST_TYPE);
      }
      
      public function setNoneGroupData(param1:Array, param2:Array, param3:String, param4:int) : void
      {
         this.paneMC.txt_name.text = StringUtil.substitute(Globalization.getString("copy.70"),param3);
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         var _loc7_:Array = [];
         var _loc8_:Array = [];
         var _loc9_:uint = 0;
         for(; _loc9_ < 15; _loc9_++)
         {
            if(!(Boolean(param1) && Boolean(param1[_loc9_])))
            {
               continue;
            }
            switch(param1[_loc9_].group_id)
            {
               case Environment.GROUP_WEST:
                  _loc6_.push(param1[_loc9_]);
                  break;
               case Environment.GROUP_SOUTH:
                  _loc5_.push(param1[_loc9_]);
                  break;
               case Environment.GROUP_NORTH:
                  _loc7_.push(param1[_loc9_]);
                  break;
               default:
                  _loc8_.push(param1[_loc9_]);
            }
         }
         param2.sortOn("rank",Array.NUMERIC);
         if(param4 != 0)
         {
            this.paneMC.westBj.visible = true;
            this.paneMC.northBj.visible = true;
            this.paneMC.southBj.visible = true;
            this.setGroupData(_loc5_,_loc6_,_loc7_,param2.splice(0,3));
         }
         else
         {
            this.paneMC.westBj.visible = false;
            this.paneMC.northBj.visible = false;
            this.paneMC.southBj.visible = false;
            this.setGroupData(_loc8_.slice(0,5),_loc8_.slice(5,10),_loc8_.slice(10,15),param2.splice(0,3));
         }
      }
      
      private function setInfo(param1:UIBox, param2:Array, param3:int) : void
      {
         var _loc5_:BattleInfoItem = null;
         param1.clearAllChild(param1);
         var _loc4_:uint = 0;
         while(_loc4_ < param2.length)
         {
            if(param2[_loc4_].uid != 0)
            {
               _loc5_ = new BattleInfoItem();
               _loc5_.addEventListener(TextEvent.LINK,this.onLink);
               _loc5_.addEventListener(MouseEvent.CLICK,this.clickLinkHandler);
               _loc5_.setData(param2[_loc4_]);
               param1.addChild(_loc5_);
            }
            _loc4_++;
         }
      }
      
      private function clickLinkHandler(param1:MouseEvent) : void
      {
         if(this.link == null)
         {
            return;
         }
         var _loc2_:String = this.link.text.split("_")[0];
         var _loc3_:int = int(this.link.text.split("_")[1]);
         switch(_loc2_)
         {
            case "user":
               if(MainData.getInstance().userData.uid == _loc3_)
               {
                  return;
               }
               this.selectedUser = this.link.text.split("_")[2];
               UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_,this.selectedUser);
               MenuInfo.show(stage.mouseX,stage.mouseY,_loc3_);
               break;
            case "battle":
               dispatchEvent(new DataEvent(PLAY_BATTLE_RECORD,false,false,_loc3_.toString()));
               break;
            case "view":
               openModule(ModuleName.MODULE_PUSHCOPY_HERO_INFO,true,(param1.currentTarget as BattleInfoItem).heros);
         }
         this.link = null;
      }
      
      private function onLink(param1:TextEvent) : void
      {
         param1.stopImmediatePropagation();
         this.link = param1;
      }
   }
}

import mmo.ext.filter.FilterLib;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;
import util.Globalization;

class BattleInfoItem extends UISprite
{
   
   private var lvLbl:Label;
   
   public var nameLbl:Label;
   
   private var battleLbl:Label;
   
   private var _heros:Array;
   
   public function BattleInfoItem()
   {
      super();
      this.lvLbl = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
      addChild(this.lvLbl);
      this.nameLbl = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
      this.nameLbl.x = 6;
      addChild(this.nameLbl);
      this.battleLbl = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
      this.battleLbl.x = 140;
      addChild(this.battleLbl);
   }
   
   public function get heros() : Array
   {
      return this._heros;
   }
   
   public function set heros(param1:Array) : void
   {
      this._heros = param1;
   }
   
   public function setData(param1:Object) : void
   {
      this._heros = param1.heroes;
      this.nameLbl.htmlText = "<u><a href= \'event:user_" + param1.uid + "_" + param1.uname + "\'>" + param1.serverName + "." + param1.uname + "</a></u>";
      this.battleLbl.htmlText = "<a href= \'event:view_0\'>" + Globalization.getString("Gl.106") + "</a>";
   }
}
