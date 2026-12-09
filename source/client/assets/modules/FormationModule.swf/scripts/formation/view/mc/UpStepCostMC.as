package formation.view.mc
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UpStepCostMC extends UISprite
   {
      
      private var cost:CostItem;
      
      private var has:CostItem;
      
      private var desc:CostItem;
      
      public function UpStepCostMC()
      {
         super();
         this.has = new CostItem(null,"left");
         this.has.y = 0;
         addChild(this.has);
         this.desc = new CostItem(TextFormatLib.format_0xFF0000_12px);
         this.desc.y = 28;
         addChild(this.desc);
         this.cost = new CostItem();
         this.cost.y = 56;
         addChild(this.cost);
      }
      
      public function setData(param1:FormationData) : void
      {
         var _loc8_:IBasicInterface = null;
         var _loc2_:Array = param1.stepCostItem;
         var _loc3_:int = int(param1.stepCostItemNum[param1.step]);
         var _loc4_:int = int(param1.stepCostExperience[param1.step]);
         var _loc5_:int = int(_loc2_.length);
         var _loc6_:String = "";
         var _loc7_:String = "";
         var _loc9_:String = "";
         var _loc10_:Array = [];
         var _loc11_:int = 0;
         while(_loc11_ < _loc5_)
         {
            _loc8_ = ItemManager.getInstance().getItemTemplate(_loc2_[_loc11_]);
            _loc9_ += _loc8_.name;
            _loc6_ += StringUtil.substitute(Globalization.getString("formation.26"),_loc3_,_loc8_.name) + "    ";
            _loc10_.push([UrlManager.getItemImgUrl(_loc8_.smallSmallitem),_loc7_.length]);
            _loc7_ += _loc8_.name + "：" + "<font color=\'#fff600\'>" + MainData.getInstance().bagData.userBag.numItems(_loc2_[_loc11_]) + "</font>";
            if(_loc11_ + 1 != _loc5_)
            {
               _loc7_ += "        ";
               _loc9_ += "、";
            }
            _loc11_++;
         }
         _loc6_ += StringUtil.substitute(Globalization.getString("formation.26"),_loc4_,Globalization.getString("Gl.19")) + "\n";
         this.cost.txt_Info.htmlText = _loc6_;
         this.has.txt_Info.htmlText = _loc7_;
         this.has.addIcon(_loc10_,_loc7_);
         this.desc.txt_Info.text = StringUtil.substitute(Globalization.getString("formation.29"),_loc9_);
      }
   }
}

import flash.display.Sprite;
import flash.geom.Rectangle;
import flash.text.TextFormat;
import game.manager.UIManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.container.Icon;
import mmo.ui.control.UISkin;
import mmo.ui.control.UISprite;
import mmo.ui.control.label.Label;
import util.createLabel;

class CostItem extends Sprite
{
   
   public var txt_Info:Label;
   
   private var container:UISprite;
   
   public function CostItem(param1:TextFormat = null, param2:String = "center")
   {
      super();
      var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
      _loc3_.setSize(240,25);
      addChild(_loc3_);
      param1 ||= TextFormatLib.format_0xFFB932_12px;
      this.txt_Info = createLabel("",0,4,246,this,param2,param1);
   }
   
   public function addIcon(param1:Array, param2:String) : void
   {
      var _loc4_:Icon = null;
      var _loc6_:Rectangle = null;
      this.txt_Info.x = (246 - this.txt_Info.textWidth) / 2;
      this.container = this.container || new UISprite();
      this.container.parent || addChild(this.container);
      this.container.clearAllChild(this.container);
      var _loc3_:int = int(param1.length);
      var _loc5_:int = 0;
      while(_loc5_ < _loc3_)
      {
         _loc4_ = new Icon();
         _loc6_ = this.txt_Info.getCharBoundaries(param1[_loc5_][1]);
         _loc4_.x = _loc6_.x + this.txt_Info.x - 18;
         _loc4_.setData(param1[_loc5_][0]);
         _loc4_.y = 6;
         this.container.addChild(_loc4_);
         _loc5_++;
      }
   }
}
